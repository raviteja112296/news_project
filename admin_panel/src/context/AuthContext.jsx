import { createContext, useContext, useEffect, useState } from "react";
import { auth } from "../firebase/config";
import { 
  onAuthStateChanged, 
  signInWithEmailAndPassword, 
  signOut 
} from "firebase/auth";

const AuthContext = createContext();

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    console.log("🔐 Auth listener started");

    const unsub = onAuthStateChanged(auth, (user) => {
      if (user) {
        console.log("✅ User logged in:", user.email);
      } else {
        console.log("🚪 User logged out");
      }

      setUser(user);
      setLoading(false);
    });

    return () => {
      console.log("🛑 Auth listener stopped");
      unsub();
    };
  }, []);

  const login = async (email, password) => {
    console.log("🔑 Attempting login:", email);

    try {
      const res = await signInWithEmailAndPassword(auth, email, password);
      console.log("✅ Login success:", res.user.email);
      return res;
    } catch (err) {
      console.error("❌ Login error:", err.message);
      throw err;
    }
  };

  const logout = async () => {
    console.log("🚪 Logging out...");

    try {
      await signOut(auth);
      console.log("✅ Logout successful");
    } catch (err) {
      console.error("❌ Logout error:", err.message);
    }
  };

  return (
    <AuthContext.Provider value={{ user, login, logout, loading }}>
      {!loading && children}
    </AuthContext.Provider>
  );
}

export const useAuth = () => useContext(AuthContext);