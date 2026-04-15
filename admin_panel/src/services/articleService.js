// import { db } from "../firebase/config";
// import { collection, addDoc, Timestamp } from "firebase/firestore";
// import axios from "axios";

// export const addArticle = async (article) => {
//   console.log("📰 Saving article...");

//   const docRef = await addDoc(collection(db, "articles"), {
//     ...article,
//     publishedAt: Timestamp.now(),
//   });

//   console.log("✅ Article saved:", docRef.id);

//   // 🔔 Trigger notification
//   try {
//     await axios.post("http://localhost:5000/send-notification", {
//       title: article.title,
//       body: article.body,
//     });

//     console.log("🔔 Notification sent");
//   } catch (err) {
//     console.error("❌ Notification error:", err.message);
//   }
// };
import { db } from "../firebase/config";
import {
  collection,
  addDoc,
  getDocs,
  deleteDoc,
  doc,
  Timestamp
} from "firebase/firestore";


export const addArticle = async (article) => {
  console.log("📰 Saving article...");

  try {
    const docRef = await addDoc(collection(db, "articles"), {
      ...article,
      status: article.status || "draft",
      publishedAt: Timestamp.now(),
    });

    console.log("✅ Article saved:", docRef.id);
    return docRef.id;

  } catch (err) {
    console.error("❌ Firestore error:", err.message);
    throw err;
  }
};
export const getArticles = async () => {
  const snapshot = await getDocs(collection(db, "articles"));

  return snapshot.docs.map(doc => ({
    id: doc.id,
    ...doc.data()
  }));
};

// ✅ Delete Article
export const deleteArticle = async (id) => {
  await deleteDoc(doc(db, "articles", id));
};