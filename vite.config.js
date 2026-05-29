import { defineConfig } from "vite";
import plugin from "vite-plugin-elm";
import tailwindcss from "@tailwindcss/vite";

export default defineConfig({
  plugins: [plugin(), tailwindcss()],
});
