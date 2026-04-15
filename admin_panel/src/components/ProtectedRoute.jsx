import { Navigate } from "react-router-dom";
import { useAuth } from "../context/AuthContext";

export default function ProtectedRoute({ children }) {
  const { user, loading } = useAuth();

  if (loading) return <div>Loading...</div>;

  if (!user) {
    console.log("🚫 Unauthorized access");
    return <Navigate to="/" />;
  }

  console.log("✅ Authorized:", user.email);

  return children;
}