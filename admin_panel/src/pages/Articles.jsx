import { useEffect, useState } from "react";
import Layout from "../components/Layout";
import { getArticles, deleteArticle } from "../services/articleService";

export default function Articles() {
  const [articles, setArticles] = useState([]);

  useEffect(() => {
    fetchData();
  }, []);

  const fetchData = async () => {
    try {
      const data = await getArticles();
      console.log("📊 Articles:", data);
      setArticles(data);
    } catch (err) {
      console.error(err);
    }
  };

  const handleDelete = async (id) => {
    if (!window.confirm("Delete this article?")) return;

    try {
      await deleteArticle(id);
      fetchData(); // refresh list
    } catch (err) {
      alert("Delete failed");
    }
  };

  return (
    <Layout>
      <h2>📰 Articles</h2>

      {articles.length === 0 ? (
        <p>No articles found</p>
      ) : (
        <div style={{ marginTop: 20 }}>
          {articles.map((a) => (
            <div key={a.id} style={card}>
              
              <img src={a.imageUrl} alt="" style={img} />

              <div style={{ flex: 1 }}>
                <h3>{a.title}</h3>
                <p>{a.category}</p>
                <p>✍ {a.author}</p>
              </div>

              <button onClick={() => handleDelete(a.id)}>
                ❌ Delete
              </button>

            </div>
          ))}
        </div>
      )}
    </Layout>
  );
}

const card = {
  display: "flex",
  gap: 15,
  padding: 10,
  border: "1px solid #ddd",
  marginBottom: 10,
  alignItems: "center"
};

const img = {
  width: 100,
  height: 70,
  objectFit: "cover"
};