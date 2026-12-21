import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "FixLearn | Learn without limits", description: "A modern learning management platform for curious minds." };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
