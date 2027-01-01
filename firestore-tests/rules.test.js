// Firestore security-rules tests for MyDays.
//
// Run from this folder:
//   npm install
//   npm test          # starts the Firestore emulator and runs these tests
//
// Needs Java (for the emulator) and firebase-tools. The emulator port (8080)
// must match ../firebase.json.

const { readFileSync } = require('fs');
const { join } = require('path');
const { before, after, beforeEach, test } = require('node:test');
const {
  initializeTestEnvironment,
  assertFails,
  assertSucceeds,
} = require('@firebase/rules-unit-testing');
const { doc, getDoc, setDoc, updateDoc, deleteDoc } = require('firebase/firestore');

const FAMILY = 'fam1';
const CODE = 'ABC123';
const OWNER = 'owner_uid';
const PARENT2 = 'parent2_uid';
const CHILD = 'child_uid';
const OUTSIDER = 'outsider_uid';
const M_PARENT = 'm_parent';
const M_PARENT2 = 'm_parent2';
const M_CHILD = 'm_child';
const M_OPEN = 'm_open';
const M_OPEN_PARENT = 'm_open_parent';

let testEnv;

const asUser = (uid) =>
  uid
    ? testEnv.authenticatedContext(uid).firestore()
    : testEnv.unauthenticatedContext().firestore();

async function seedTask(id, data) {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), `families/${FAMILY}/tasks/${id}`), {
      id,
      ...data,
    });
  });
}

before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'mydays-rules-test',
    firestore: {
      rules: readFileSync(join(__dirname, '..', 'firestore.rules'), 'utf8'),
      host: '127.0.0.1',
      port: 8080,
    },
  });
});

after(async () => {
  await testEnv.cleanup();
});

beforeEach(async () => {
  await testEnv.clearFirestore();
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, `families/${FAMILY}`), {
      name: 'Fam',
      inviteCode: CODE,
      allowChildAddTasks: false,
      ownerUid: OWNER,
    });
    await setDoc(doc(db, `families/${FAMILY}/members/${M_PARENT}`), {
      id: M_PARENT, name: 'Mom', emoji: '👩', colorValue: 1, role: 'parent', uid: OWNER,
    });
    await setDoc(doc(db, `families/${FAMILY}/members/${M_PARENT2}`), {
      id: M_PARENT2, name: 'Dad', emoji: '👨', colorValue: 5, role: 'parent', uid: PARENT2,
    });
    await setDoc(doc(db, `families/${FAMILY}/members/${M_CHILD}`), {
      id: M_CHILD, name: 'Kid', emoji: '🧒', colorValue: 2, role: 'child', uid: CHILD,
    });
    await setDoc(doc(db, `families/${FAMILY}/members/${M_OPEN}`), {
      id: M_OPEN, name: 'Open', emoji: '🧒', colorValue: 3, role: 'child', uid: null,
    });
    await setDoc(doc(db, `families/${FAMILY}/members/${M_OPEN_PARENT}`), {
      id: M_OPEN_PARENT, name: 'OpenParent', emoji: '👤', colorValue: 6, role: 'parent', uid: null,
    });
    await setDoc(doc(db, `users/${OWNER}`), { familyId: FAMILY, memberId: M_PARENT });
    await setDoc(doc(db, `users/${PARENT2}`), { familyId: FAMILY, memberId: M_PARENT2 });
    await setDoc(doc(db, `users/${CHILD}`), { familyId: FAMILY, memberId: M_CHILD });
    // The outsider forges a user doc pointing at a real member they do NOT own.
    await setDoc(doc(db, `users/${OUTSIDER}`), { familyId: FAMILY, memberId: M_PARENT });
    await setDoc(doc(db, `invites/${CODE}`), {
      familyId: FAMILY,
      openMembers: [{ id: M_OPEN, name: 'Open', emoji: '🧒', colorValue: 3 }],
    });
  });
});

// ── Outsider ────────────────────────────────────────────────────────────────

test('outsider cannot read the family', async () => {
  await assertFails(getDoc(doc(asUser(OUTSIDER), `families/${FAMILY}`)));
});

test('outsider cannot read members', async () => {
  await assertFails(getDoc(doc(asUser(OUTSIDER), `families/${FAMILY}/members/${M_CHILD}`)));
});

test('outsider cannot read tasks', async () => {
  await assertFails(getDoc(doc(asUser(OUTSIDER), `families/${FAMILY}/tasks/anything`)));
});

test('a forged user doc does NOT grant membership', async () => {
  // OUTSIDER's user doc points at M_PARENT, but that member's uid is OWNER.
  await assertFails(getDoc(doc(asUser(OUTSIDER), `families/${FAMILY}/members/${M_OPEN}`)));
});

test('outsider cannot write a task', async () => {
  await assertFails(setDoc(doc(asUser(OUTSIDER), `families/${FAMILY}/tasks/t1`), { id: 't1', title: 'x' }));
});

test('outsider cannot delete a member', async () => {
  await assertFails(deleteDoc(doc(asUser(OUTSIDER), `families/${FAMILY}/members/${M_CHILD}`)));
});

// ── Child member ──────────────────────────────────────────────────────────────

test('child can read tasks', async () => {
  await assertSucceeds(getDoc(doc(asUser(CHILD), `families/${FAMILY}/tasks/t1`)));
});

test('child cannot promote self to parent', async () => {
  await assertFails(updateDoc(doc(asUser(CHILD), `families/${FAMILY}/members/${M_CHILD}`), { role: 'parent' }));
});

test('child cannot create a task when allowChildAddTasks is false', async () => {
  await assertFails(setDoc(doc(asUser(CHILD), `families/${FAMILY}/tasks/t2`), { id: 't2', title: 'x' }));
});

test('child cannot delete a task', async () => {
  await seedTask('t3', { title: 'x' });
  await assertFails(deleteDoc(doc(asUser(CHILD), `families/${FAMILY}/tasks/t3`)));
});

test('child can complete (update) a task', async () => {
  await seedTask('t4', { title: 'x', done: false });
  await assertSucceeds(updateDoc(doc(asUser(CHILD), `families/${FAMILY}/tasks/t4`), { done: true }));
});

// ── Parent / owner ──────────────────────────────────────────────────────────

test('parent can add a member', async () => {
  await assertSucceeds(setDoc(doc(asUser(OWNER), `families/${FAMILY}/members/newkid`), {
    id: 'newkid', name: 'N', emoji: '🧒', colorValue: 4, role: 'child', uid: null,
  }));
});

test('parent can create a task', async () => {
  await assertSucceeds(setDoc(doc(asUser(OWNER), `families/${FAMILY}/tasks/tp`), { id: 'tp', title: 'x' }));
});

test('parent can delete a task', async () => {
  await seedTask('td', { title: 'x' });
  await assertSucceeds(deleteDoc(doc(asUser(OWNER), `families/${FAMILY}/tasks/td`)));
});

test('owner can update family settings', async () => {
  await assertSucceeds(updateDoc(doc(asUser(OWNER), `families/${FAMILY}`), { allowChildAddTasks: true }));
});

test('non-owner parent cannot change ownerUid (take over the family)', async () => {
  await assertFails(updateDoc(doc(asUser(PARENT2), `families/${FAMILY}`), { ownerUid: PARENT2 }));
});

test('non-owner parent can still update other settings', async () => {
  await assertSucceeds(updateDoc(doc(asUser(PARENT2), `families/${FAMILY}`), { allowChildAddTasks: true }));
});

test('owner can change ownerUid (transfer ownership)', async () => {
  await assertSucceeds(updateDoc(doc(asUser(OWNER), `families/${FAMILY}`), { ownerUid: PARENT2 }));
});

// ── Joining ──────────────────────────────────────────────────────────────────

test('any signed-in user can get an invite by code', async () => {
  await assertSucceeds(getDoc(doc(asUser(OUTSIDER), `invites/${CODE}`)));
});

test('invites cannot be listed', async () => {
  // getDocs on the collection — denied by `allow list: if false`.
  const { getDocs, collection } = require('firebase/firestore');
  await assertFails(getDocs(collection(asUser(OUTSIDER), 'invites')));
});

test('a joiner can claim an unclaimed profile by setting only uid', async () => {
  const JOINER = 'joiner_uid';
  await assertSucceeds(updateDoc(doc(asUser(JOINER), `families/${FAMILY}/members/${M_OPEN}`), { uid: JOINER }));
});

test('a joiner cannot claim and change role at once', async () => {
  const JOINER = 'joiner2_uid';
  await assertFails(updateDoc(doc(asUser(JOINER), `families/${FAMILY}/members/${M_OPEN}`), { uid: JOINER, role: 'parent' }));
});

test('a joiner cannot claim an already-claimed profile', async () => {
  const JOINER = 'joiner3_uid';
  await assertFails(updateDoc(doc(asUser(JOINER), `families/${FAMILY}/members/${M_CHILD}`), { uid: JOINER }));
});

test('a joiner cannot claim an unclaimed PARENT profile with the code', async () => {
  const JOINER = 'joiner4_uid';
  await assertFails(updateDoc(doc(asUser(JOINER), `families/${FAMILY}/members/${M_OPEN_PARENT}`), { uid: JOINER }));
});

// ── Invite-code rotation (parents replace the code) ───────────────────────────

test('a parent can create a new invite doc', async () => {
  await assertSucceeds(setDoc(doc(asUser(OWNER), 'invites/NEWCODE'), { familyId: FAMILY, openMembers: [] }));
});

test('a parent can delete the old invite doc', async () => {
  await assertSucceeds(deleteDoc(doc(asUser(OWNER), `invites/${CODE}`)));
});

test('an outsider cannot create an invite doc', async () => {
  await assertFails(setDoc(doc(asUser(OUTSIDER), 'invites/HACKED'), { familyId: FAMILY, openMembers: [] }));
});
