import type { Metadata } from "next";
import Link from "next/link";
import "./globals.css";
import { createClient } from "@/lib/supabase/server";
import { signOut } from "@/app/actions/auth";
export const metadata: Metadata = { title: "Inkdrop — Stories worth sharing", description: "A thoughtful space to write, read and share stories." };
export default async function RootLayout({children}:{children:React.ReactNode}) {
 let user=null; try { const supabase=await createClient(); const {data}=await supabase.auth.getUser(); user=data.user; } catch {}
 return <html lang="en"><body><header className="siteHeader"><Link href="/" className="wordmark"><span>i.</span> inkdrop</Link><nav><Link href="/">Discover</Link>{user?<><Link href="/dashboard">My stories</Link><form action={signOut}><button className="navButton">Sign out</button></form></>:<><Link href="/login">Log in</Link><Link className="navCta" href="/signup">Start writing <span>↗</span></Link></>}</nav></header>{children}<footer className="siteFooter"><Link href="/" className="wordmark"><span>i.</span> inkdrop</Link><p>A little space for your big ideas.</p><small>© {new Date().getFullYear()} Inkdrop Blog</small></footer></body></html>;
}
