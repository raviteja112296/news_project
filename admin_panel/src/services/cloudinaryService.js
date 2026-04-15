import axios from "axios";

export const uploadImage = async (file) => {
  console.log("📤 Uploading image...");

  const formData = new FormData();
  formData.append("file", file);
  formData.append("upload_preset", "ambani_news");

  const res = await axios.post(
    "https://api.cloudinary.com/v1_1/dexzcnpvz/image/upload",
    formData
  );

  console.log("✅ Image uploaded:", res.data.secure_url);

  return res.data.secure_url;
};