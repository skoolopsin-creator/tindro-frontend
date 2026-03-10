import type { Metadata } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Tindro — Match. Share. Post. Love Happens.",
  description:
    "Tindro is a modern dating app to meet new people, match instantly, share stories, chat freely, and build real meaningful relationships ❤️",

  applicationName: "Tindro",

  keywords: [
    "dating app",
    "India dating app",
    "global dating app",
    "chat app",
    "meet new people",
    "relationships",
    "match",
    "Tindro",
    "find love"
  ],

  authors: [{ name: "Tindro Team" }],
  creator: "Tindro",
  publisher: "Tindro",

  icons: {
    icon: "/icons/logoT.png",
    apple: "/icons/icon-192.png"
  },

  openGraph: {
    title: "Tindro — Match. Share. Post. Love Happens ❤️",
    description:
      "Tindro is a global dating app built for real connections — Match, Share, Post, and Fall in Love.",
    url: "https://tindro.app",
    siteName: "Tindro",
    type: "website",
    locale: "en_US",
    images: [
      {
        url: "/og-image.png",
        width: 1200,
        height: 630,
        alt: "Tindro Dating App"
      }
    ]
  },

  twitter: {
    card: "summary_large_image",
    title: "Tindro — Match. Share. Post. Love Happens ❤️",
    description:
      "Meet new people, chat, match, share stories and connect on the Tindro dating app.",
    images: ["/og-image.png"]
  },

  themeColor: "#ff2d55"
};


export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body
        className={`${geistSans.variable} ${geistMono.variable} antialiased`}
      >
        {children}
      </body>
    </html>
  );
}
