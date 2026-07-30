import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Prospector Local",
  description: "Prospecção de comércio local para criação de sites.",
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="pt-BR">
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
