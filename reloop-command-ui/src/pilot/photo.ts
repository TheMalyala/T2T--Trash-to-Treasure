export async function photo(file: File) {
  if (
    !["image/jpeg", "image/png", "image/webp"].includes(file.type) ||
    file.size > 5000000
  )
    throw Error("Use JPEG, PNG or WebP under 5 MB");
  const image = await createImageBitmap(file);
  if (image.width * image.height > 16000000) {
    image.close();
    throw Error("Image exceeds 16 MP");
  }
  const canvas = document.createElement("canvas");
  const ratio = Math.min(1, 800 / Math.max(image.width, image.height));
  canvas.width = image.width * ratio;
  canvas.height = image.height * ratio;
  canvas.getContext("2d")!.drawImage(image, 0, 0, canvas.width, canvas.height);
  image.close();
  const url = canvas.toDataURL("image/jpeg");
  const digest = Array.from(
    new Uint8Array(
      await crypto.subtle.digest("SHA-256", new TextEncoder().encode(url)),
    ),
    (b) => b.toString(16).padStart(2, "0"),
  ).join("");
  return { url, digest };
}
