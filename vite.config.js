import { defineConfig } from "vite";
import elmPlugin from "vite-plugin-elm-watch";
import tailwindcss from "@tailwindcss/vite";

function elmFullReload() {
  return {
    name: "elm-full-reload",
    handleHotUpdate({ file, server }) {
      if (file.endsWith(".elm")) {
        server.ws.send({ type: "full-reload" });
        return [];
      }
    },
  };
}

export default defineConfig({
  plugins: [elmFullReload(), elmPlugin(), tailwindcss()],
});
