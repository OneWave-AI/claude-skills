#!/bin/bash
set -euo pipefail
# Scaffold a new animation project with Vite + React + Framer Motion

PROJECT_NAME="${1:-my-animation}"
STACK="${2:-framer}" # framer, threejs, p5, css
OUTPUT_DIR="${ANIMATE_OUTPUT_ROOT:-$HOME/animations}/$PROJECT_NAME"

if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "Use a lowercase project name containing letters, numbers and hyphens." >&2
  exit 1
fi
case "$STACK" in
  framer|threejs|p5|css) ;;
  *) echo "Choose framer, threejs, p5 or css." >&2; exit 1 ;;
esac
TEMPLATES="$(cd "$(dirname "$0")/../assets/template-files" && pwd)"
mkdir -p "$(dirname "$OUTPUT_DIR")"
mkdir "$OUTPUT_DIR" || exit 1
cd "$OUTPUT_DIR"
OUTPUT_DIR="$PWD"

# Create package.json
cat > "$OUTPUT_DIR/package.json" << PKGJSON
{
  "name": "$PROJECT_NAME",
  "version": "1.0.0",
  "type": "module",
  "license": "MIT",
  "scripts": {
    "dev": "vite dev --port 5173",
    "build": "vite build",
    "check": "tsc"
  },
  "dependencies": {
    "framer-motion": "^12.34.2",
    "lucide-react": "^0.545.0",
    "react": "^19.2.0",
    "react-dom": "^19.2.0",
    "clsx": "^2.1.1",
    "tailwind-merge": "^3.5.0"
  },
  "devDependencies": {
    "@tailwindcss/vite": "^4.1.14",
    "@types/node": "^20.19.0",
    "@types/react": "^19.2.0",
    "@types/react-dom": "^19.2.0",
    "@vitejs/plugin-react": "^5.0.4",
    "autoprefixer": "^10.4.21",
    "postcss": "^8.5.6",
    "tailwindcss": "^4.1.14",
    "typescript": "5.6.3",
    "vite": "^7.1.9"
  }
}
PKGJSON

case "$STACK" in
  threejs) npm pkg set 'dependencies.three=^0.180.0' 'dependencies.@react-three/fiber=^9.0.0' 'dependencies.@react-three/drei=^10.0.0' 'devDependencies.@types/three=^0.180.0' ;;
  p5) npm pkg set 'dependencies.p5=^2.0.0' ;;
esac

# Create tsconfig.json
cat > "$OUTPUT_DIR/tsconfig.json" << 'TSCONFIG'
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "isolatedModules": true,
    "moduleDetection": "force",
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": false,
    "noUnusedParameters": false,
    "noFallthroughCasesInSwitch": true,
    "paths": {
      "@/*": ["./client/src/*"]
    }
  },
  "include": ["client/src"]
}
TSCONFIG

# Create vite.config.ts
cat > "$OUTPUT_DIR/vite.config.ts" << 'VITECONFIG'
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import tailwindcss from "@tailwindcss/vite";
import path from "path";

export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: {
    alias: {
      "@": path.resolve(import.meta.dirname, "client", "src"),
    },
  },
  root: path.resolve(import.meta.dirname, "client"),
  build: {
    outDir: path.resolve(import.meta.dirname, "dist"),
    emptyOutDir: true,
  },
  server: {
    port: 5173,
  },
});
VITECONFIG

# Create postcss.config.js
cat > "$OUTPUT_DIR/postcss.config.js" << 'POSTCSS'
export default {
  plugins: {},
};
POSTCSS

# Create client directory structure
mkdir -p "$OUTPUT_DIR/client/src/components/video/video_scenes"
mkdir -p "$OUTPUT_DIR/client/src/lib/video"
mkdir -p "$OUTPUT_DIR/client/src/assets/images"

# Create index.html
cat > "$OUTPUT_DIR/client/index.html" << 'HTML'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1" />
    <title>Animation</title>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
HTML

# Create main.tsx
cat > "$OUTPUT_DIR/client/src/main.tsx" << 'MAIN'
import { createRoot } from "react-dom/client";
import App from "./App";
import "./index.css";

createRoot(document.getElementById("root")!).render(<App />);
MAIN

# Create App.tsx
cat > "$OUTPUT_DIR/client/src/App.tsx" << 'APP'
import VideoTemplate from "@/components/video/VideoTemplate";

export default function App() {
  return <VideoTemplate />;
}
APP

cp -R "$TEMPLATES/." "$OUTPUT_DIR/client/src/"
echo "Project ready at $OUTPUT_DIR"
echo "Run npm install, npm run check, then npm run dev in that directory."
