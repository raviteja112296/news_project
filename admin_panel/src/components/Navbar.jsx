import { useAuth } from "../context/AuthContext";

export default function Navbar() {
  const { user, logout } = useAuth();

  return (
    <div style={{
      height: "60px",
      background: "#fff",
      display: "flex",
      justifyContent: "space-between",
      alignItems: "center",
      padding: "0 20px",
      borderBottom: "1px solid #ddd"
    }}>
      <h3>Dashboard</h3>

      <div>
        {user?.email}
        <button onClick={logout} style={{ marginLeft: 10 }}>
          Logout
        </button>
      </div>
    </div>
  );
}