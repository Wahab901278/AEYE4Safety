export const scanAPI = {
  async scanProduct(file) {
    if (!(file instanceof Blob)) {
      throw new Error("Choose an image before reading the label.");
    }

    const form = new FormData();
    form.append("image", file);

    const response = await fetch("/api/inference/analyze-image", {
      method: "POST",
      body: form,
    });

    const payload = await response.json().catch(() => null);

    if (!response.ok) {
      throw new Error(
        payload?.detail ||
          payload?.message ||
          payload?.error ||
          "The label could not be read."
      );
    }

    if (!payload) {
      throw new Error("The server returned an invalid response.");
    }

    return payload;
  },
};
