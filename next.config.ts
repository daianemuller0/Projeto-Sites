import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  images: {
    // Fotos vêm da Google Places API (host de mídia do Google).
    remotePatterns: [
      { protocol: "https", hostname: "**.googleusercontent.com" },
      { protocol: "https", hostname: "places.googleapis.com" },
      { protocol: "https", hostname: "maps.googleapis.com" },
    ],
  },
};

export default nextConfig;
