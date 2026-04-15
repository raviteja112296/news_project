import { Link } from "react-router-dom";

export default function Sidebar() {
  return (
    <div style={{
      width: "220px",
      height: "100vh",
      background: "#111",
      color: "#fff",
      padding: "20px"
    }}>
      <h2>📰 Admin</h2>

      <nav style={{ marginTop: 30 }}>
        <Link to="/dashboard" style={linkStyle}>Dashboard</Link>
        <Link to="/add-article" style={linkStyle}>Add Article</Link>
        <Link to="/articles" style={linkStyle}>Articles</Link>
      </nav>
    </div>
  );
}

const linkStyle = {
  display: "block",
  color: "#fff",
  margin: "10px 0",
  textDecoration: "none"
};