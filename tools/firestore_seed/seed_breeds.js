const fs = require('fs');
const admin = require('firebase-admin');

// 1. Перевір, що шлях до ключа правильний
// якщо файл лежить поряд зі скриптом і називається serviceAccountKey.json – все ок
const serviceAccount = require('./serviceAccountKey.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();

async function seedBreeds() {
  // 2. breeds.json – ваш файл із породами (той, що ми тільки що зробили)
  const raw = fs.readFileSync('./breeds.json', 'utf-8');
  const breeds = JSON.parse(raw);

  const batch = db.batch();
  const breedsCol = db.collection('breeds');

  breeds.forEach((b) => {
    const docRef = breedsCol.doc(b.id); // id з JSON → id документа
    batch.set(docRef, {
      type: b.type,
      nameUa: b.nameUa,
      modelLabel: b.modelLabel,
      order: b.order,
      descriptionUa: b.descriptionUa,
      // 🔹 ДОДАЛИ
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
