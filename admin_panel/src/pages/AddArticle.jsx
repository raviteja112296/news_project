import { useState } from "react";
import Layout from "../components/Layout";
import { uploadImage } from "../services/cloudinaryService";
import { addArticle } from "../services/articleService";

export default function AddArticle() {
  const [title, setTitle] = useState("");
  const [body, setBody] = useState("");
  const [category, setCategory] = useState("");
  const [author, setAuthor] = useState("");
  const [file, setFile] = useState(null);
  const [isBreaking, setIsBreaking] = useState(false);
const [status, setStatus] = useState("draft");
  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      if (!file) {
        alert("Select image");
        return;
      }

      const imageUrl = await uploadImage(file);

      await addArticle({
        title,
        body,
        imageUrl,
        category,
        author,
        language: "Kannada",
        isBreaking,
        videoUrl: "",
         status,
      });

      alert("Published 🚀");

    } catch (err) {
      alert("Error");
    }
  };

  return (
    <Layout>
      <h2>➕ Add Article</h2>

      <form onSubmit={handleSubmit} style={{ maxWidth: 500 }}>
        
        <input placeholder="Title" onChange={(e) => setTitle(e.target.value)} /><br /><br />

        <textarea placeholder="Body" onChange={(e) => setBody(e.target.value)} /><br /><br />

        <input placeholder="Category" onChange={(e) => setCategory(e.target.value)} /><br /><br />

        <input placeholder="Author" onChange={(e) => setAuthor(e.target.value)} /><br /><br />

        <input type="file" onChange={(e) => setFile(e.target.files[0])} /><br /><br />

        <label>
          Breaking:
          <input type="checkbox" onChange={() => setIsBreaking(!isBreaking)} />
        </label><br /><br />
        <select onChange={(e) => setStatus(e.target.value)}>
  <option value="draft">Draft</option>
  <option value="published">Published</option>
</select><br /><br />

        <button type="submit">Publish</button>
      </form>
    </Layout>
  );
}