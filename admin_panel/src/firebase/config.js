import { initializeApp } from "firebase/app";
import { getFirestore } from "firebase/firestore";
import { getAuth } from "firebase/auth";

const firebaseConfig = {
  apiKey: "AIzaSyD3Av4YPhE_oeXiKfc6vX3tLHacUCJNFqw",
  authDomain: "ambani-news-tv.firebaseapp.com",
  projectId: "ambani-news-tv",
  storageBucket: "ambani-news-tv.firebasestorage.app",
  messagingSenderId: "54354043174",
  appId: "1:54354043174:web:433cf8c9b2b1d29f02e1e7",
  measurementId: "G-3345H3M6NH"
};

const app = initializeApp(firebaseConfig);
console.log("🔥 Firebase initialized (Admin Panel)");
export const db = getFirestore(app);
export const auth = getAuth(app);