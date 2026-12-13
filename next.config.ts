import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // keep workspace tracing inside this project (avoids multiple-lockfile warning)
  outputFileTracingRoot: __dirname,
  // separate build dirs so `next dev` (:3000) and `next start` (:3006)
  // can never clobber each other's chunks
  distDir: process.env.NEXT_DIST_DIR || ".next",
  // Node-native packages must run outside the webpack bundle
  serverExternalPackages: [
    "nodemailer",
    "imapflow",
    "@prisma/client",
    "bcryptjs",
  ],
  // dev-only floating indicator swallows the first wheel gesture on each page
  devIndicators: false,
  experimental: {
    serverActions: {
      bodySizeLimit: "4mb",
    },
  },
};

export default nextConfig;
