import type { Metadata, Viewport } from "next";
import "./globals.css";

const siteUrl = process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000";

export const metadata: Metadata = {
  metadataBase: new URL(siteUrl),
  title: { default: "TAM.wear, prêt-à-porter au Sénégal", template: "%s | TAM.wear" },
  description: "Vêtements cousus pour femmes, hommes et enfants. Commandez en ligne, livraison partout au Sénégal.",
  openGraph: { type: "website", locale: "fr_SN", siteName: "TAM.wear" },
};

export const viewport: Viewport = {
  themeColor: "#fbf9f5",
  width: "device-width",
  initialScale: 1,
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="fr">
      <body className="min-h-dvh">{children}</body>
    </html>
  );
}
