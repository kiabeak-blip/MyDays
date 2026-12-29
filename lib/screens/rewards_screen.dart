import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import '../models/task.dart';
import '../models/family_member.dart';
import '../widgets/member_avatar.dart';

const Color _starColor = Color(0xFFF5A623);

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final members = provider.members;
    final now = DateTime.now();
    final weekStart = Task.weekStart(now);

    if (members.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l.navRewards)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              l.noMembersEmpty,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
            ),
          ),
        ),
      );
    }

    final ranked = [...members]
      ..sort((a, b) => _weekCount(provider.tasks, b.id, weekStart, now, onlyDone: true)
          .compareTo(_weekCount(provider.tasks, a.id, weekStart, now, onlyDone: true)));
    final familyStars = members.fold<int>(
        0, (sum, m) => sum + _weekCount(provider.tasks, m.id, weekStart, now, onlyDone: true));

    return Scaffold(
      appBar: AppBar(title: Text(l.navRewards)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: _starColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.star_rounded, color: _starColor, size: 36),
                const SizedBox(height: 4),
                Text(
                  '$familyStars',
                  style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: _starColor,
                      height: 1.1),
                ),
                Text(
                  l.starsThisWeek,
                  style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...ranked.map((m) {
            final stars = _weekCount(provider.tasks, m.id, weekStart, now, onlyDone: true);
            final possible = _weekCount(provider.tasks, m.id, weekStart, now, onlyDone: false);
            assert(stars <= possible, 'stars ($stars) cannot exceed possible ($possible)');
            final pct = possible == 0 ? 0.0 : stars / possible;
            return _StarRow(member: m, stars: stars, progress: pct);
          }),
        ],
      ),
    );
  }
}

// Stars earned (onlyDone: true) or assignable (onlyDone: false) this week for a
// member. 1 completed task-instance = 1 star.
// shortcut: counts weekStart..today with a fixed 1-star rule; upgrade to
// configurable rules when redeemable rewards land.
int _weekCount(List<Task> tasks, String memberId, DateTime weekStart, DateTime now,
    {required bool onlyDone}) {
  var count = 0;
  for (var i = 0; i < 7; i++) {
    final day = DateTime(weekStart.year, weekStart.month, weekStart.day + i);
    if (day.isAfter(now)) break;
    for (final t in tasks) {
      if (!t.memberIds.contains(memberId)) continue;
      if (!t.appliesToDate(day)) continue;
      if (!onlyDone || t.completionsForDate(day)[memberId] == true) count++;
    }
  }
  return count;
}

class _StarRow extends StatelessWidget {
  final FamilyMember member;
  final int stars;
  final double progress;

  const _StarRow({
    required this.member,
    required this.stars,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            MemberAvatar(member: member, radius: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        member.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: _starColor, size: 16),
                          const SizedBox(width: 2),
                          Text(
                            '$stars',
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, color: _starColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: _starColor.withValues(alpha: 0.12),
                      valueColor: const AlwaysStoppedAnimation(_starColor),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
