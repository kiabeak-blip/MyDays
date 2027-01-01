// One-time backfill: create an invites/{CODE} roster doc for every existing
// family, so joining keeps working after the locked-down Firestore rules go
// live. Safe to re-run — each invite is overwritten from current member state.
//
// Run with a service account that can read/write Firestore:
//   GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
//     node tools/migrate_invites.js
//
// Requires: npm i firebase-admin  (run from a scratch folder, not the app).

const { initializeApp, applicationDefault } = require('firebase-admin/app');
const { getFirestore } = require('firebase-admin/firestore');

initializeApp({ credential: applicationDefault(), projectId: 'mydays-84ed9' });
const db = getFirestore();

(async () => {
  const families = await db.collection('families').get();
  let written = 0;

  for (const fam of families.docs) {
    const code = String(fam.data().inviteCode || '').toUpperCase();
    if (!code) {
      console.warn(`skip (no inviteCode): families/${fam.id}`);
      continue;
    }

    const members = await db.collection(`families/${fam.id}/members`).get();
    const openMembers = members.docs
      .map((d) => d.data())
      // Only unclaimed non-parent profiles are joinable with a code.
      .filter((m) => m.uid == null && m.role !== 'parent')
      .map((m) => ({
        id: m.id,
        name: m.name,
        emoji: m.emoji,
        colorValue: m.colorValue,
      }));

    await db.collection('invites').doc(code).set({
      familyId: fam.id,
      openMembers,
    });
    written++;
    console.log(`invite ${code} -> ${fam.id} (${openMembers.length} open)`);
  }

  console.log(`Done. ${written} invite(s) written.`);
  process.exit(0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
