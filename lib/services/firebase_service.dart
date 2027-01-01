import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/family_member.dart';
import '../models/task.dart';

class FamilySettings {
  final String familyId;
  final String name;
  final String inviteCode;
  final bool allowChildAddTasks;
  final String ownerUid;

  const FamilySettings({
    required this.familyId,
    required this.name,
    required this.inviteCode,
    required this.allowChildAddTasks,
    required this.ownerUid,
  });

  FamilySettings copyWith({bool? allowChildAddTasks}) => FamilySettings(
        familyId: familyId,
        name: name,
        inviteCode: inviteCode,
        allowChildAddTasks: allowChildAddTasks ?? this.allowChildAddTasks,
        ownerUid: ownerUid,
      );

  Map<String, dynamic> toMap() => {
        'name': name,
        'inviteCode': inviteCode,
        'allowChildAddTasks': allowChildAddTasks,
        'ownerUid': ownerUid,
        'createdAt': FieldValue.serverTimestamp(),
      };
}

/// Result of resolving an invite code: the family to join and the profiles
/// still open to claim (name/emoji/colour only — no account data).
class InviteLookup {
  final String familyId;
  final List<FamilyMember> openMembers;
  const InviteLookup({required this.familyId, required this.openMembers});
}

class FirebaseService {
  final _db = FirebaseFirestore.instance;

  // ── Family ──────────────────────────────────────────────────────────────

  Future<FamilySettings> createFamily(String ownerUid, String familyName) async {
    final code = _generateCode();
    final ref = _db.collection('families').doc();
    final settings = FamilySettings(
      familyId: ref.id,
      name: familyName,
      inviteCode: code,
      allowChildAddTasks: false,
      ownerUid: ownerUid,
    );
    await ref.set(settings.toMap());
    return settings;
  }

  // ── Invites ─────────────────────────────────────────────────────────────
  // A joiner resolves a code against invites/{CODE}, which exposes only the
  // family id and the unclaimed profiles. The families and members collections
  // stay unreadable to non-members, so codes and other families are never
  // listable.

  Future<InviteLookup?> lookupInvite(String code) async {
    final doc =
        await _db.collection('invites').doc(code.trim().toUpperCase()).get();
    if (!doc.exists) return null;
    final data = doc.data()!;
    final members = (data['openMembers'] as List? ?? const [])
        .map((m) => FamilyMember.fromJson(Map<String, dynamic>.from(m as Map)))
        .toList();
    return InviteLookup(
      familyId: data['familyId'] as String,
      openMembers: members,
    );
  }

  /// Rebuilds the public invite roster from the family's current members.
  /// Called whenever members change so the joinable list stays in step.
  Future<void> syncInvite(String familyId) async {
    final fam = await _db.collection('families').doc(familyId).get();
    if (!fam.exists) return;
    final code = (fam.data()!['inviteCode'] as String).toUpperCase();
    final snap = await _db.collection('families/$familyId/members').get();
    final open = snap.docs
        .map((d) => FamilyMember.fromJson(d.data()))
        // Only unclaimed NON-parent profiles are joinable with a code; a parent
        // must promote a joined member (see firestore.rules member claim).
        .where((m) => m.uid == null && !m.isParent)
        .map((m) => {
              'id': m.id,
              'name': m.name,
              'emoji': m.emoji,
              'colorValue': m.colorValue,
            })
        .toList();
    await _db.collection('invites').doc(code).set({
      'familyId': familyId,
      'openMembers': open,
    });
  }

  Stream<FamilySettings?> watchFamily(String familyId) =>
      _db.collection('families').doc(familyId).snapshots().map((snap) {
        if (!snap.exists) return null;
        final d = snap.data()!;
        return FamilySettings(
          familyId: snap.id,
          name: d['name'] as String,
          inviteCode: d['inviteCode'] as String,
          allowChildAddTasks: d['allowChildAddTasks'] as bool? ?? false,
          ownerUid: d['ownerUid'] as String,
        );
      });

  Future<void> updateAllowChildAddTasks(String familyId, bool value) =>
      _db.collection('families').doc(familyId).update({'allowChildAddTasks': value});

  /// Replaces the family's invite code: the old code stops working immediately.
  /// Returns the new code. Parents only (enforced by rules).
  Future<String> replaceInviteCode(String familyId) async {
    final fam = await _db.collection('families').doc(familyId).get();
    if (!fam.exists) throw StateError('family $familyId not found');
    final oldCode = (fam.data()!['inviteCode'] as String).toUpperCase();
    final newCode = _generateCode();
    await _db.collection('families').doc(familyId).update({'inviteCode': newCode});
    await syncInvite(familyId); // writes invites/{newCode}
    if (newCode != oldCode) {
      await _db.collection('invites').doc(oldCode).delete();
    }
    return newCode;
  }

  // ── User↔Family mapping ─────────────────────────────────────────────────

  Future<Map<String, dynamic>?> getUserRecord(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    return doc.exists ? doc.data() : null;
  }

  Future<void> setUserRecord(String uid, String familyId, String memberId) =>
      _db.collection('users').doc(uid).set({
        'familyId': familyId,
        'memberId': memberId,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> deleteUserRecord(String uid) =>
      _db.collection('users').doc(uid).delete();

  // ── Members ─────────────────────────────────────────────────────────────

  Stream<List<FamilyMember>> watchMembers(String familyId) =>
      _db.collection('families/$familyId/members').snapshots().map(
            (snap) => snap.docs.map((d) => FamilyMember.fromJson(d.data())).toList(),
          );

  Future<FamilyMember?> getMember(String familyId, String memberId) async {
    final doc = await _db
        .collection('families/$familyId/members')
        .doc(memberId)
        .get();
    if (!doc.exists) return null;
    return FamilyMember.fromJson(doc.data()!);
  }

  Future<void> setMember(String familyId, FamilyMember member) async {
    await _db
        .collection('families/$familyId/members')
        .doc(member.id)
        .set(member.toJson());
    await syncInvite(familyId);
  }

  Future<void> deleteMember(String familyId, String memberId) async {
    await _db.collection('families/$familyId/members').doc(memberId).delete();
    await syncInvite(familyId);
  }

  Future<void> updateMemberUid(String familyId, String memberId, String? uid) =>
      _db.collection('families/$familyId/members').doc(memberId).update({'uid': uid});

  // ── Tasks ───────────────────────────────────────────────────────────────

  Stream<List<Task>> watchTasks(String familyId) =>
      _db.collection('families/$familyId/tasks').snapshots().map(
            (snap) => snap.docs.map((d) => Task.fromJson(d.data())).toList(),
          );

  Future<void> setTask(String familyId, Task task) =>
      _db.collection('families/$familyId/tasks').doc(task.id).set(task.toJson());

  Future<void> deleteTask(String familyId, String taskId) =>
      _db.collection('families/$familyId/tasks').doc(taskId).delete();

  // ── Helpers ─────────────────────────────────────────────────────────────

  static String _generateCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    return List.generate(6, (_) => chars[r.nextInt(chars.length)]).join();
  }
}
