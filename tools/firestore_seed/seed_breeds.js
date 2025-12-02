const fs = require('fs');
const admin = require('firebase-admin');

const serviceAccount = require('./serviceAccountKey.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();

async function seedBreeds() {

  const raw = fs.readFileSync('./breeds.json', 'utf-8');
  const breeds = JSON.parse(raw);

  const batch = db.batch();
  const breedsCol = db.collection('breeds');

  breeds.forEach((b) => {
    const docRef = breedsCol.doc(b.id); 
    batch.set(docRef, {
      type: b.type,
      nameUa: b.nameUa,
      modelLabel: b.modelLabel,
      order: b.order,
      descriptionUa: b.descriptionUa,

      descriptionFullUa: b.descriptionFullUa,
      imageUrl: b.imageUrl,
      externalUrl: b.externalUrl
    });
  });

  await batch.commit();
  console.log(`Imported ${breeds.length} breeds.`);
  process.exit(0);
}

seedBreeds().catch((e) => {
  console.error(e);
  process.exit(1);
});
