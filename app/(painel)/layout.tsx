import Link from "next/link";

const NAV = [
  { href: "/", label: "Leads" },
  { href: "/dashboard", label: "Dashboard" },
  { href: "/exportar", label: "Exportar" },
];

export default function PainelLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <div className="min-h-screen">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
          <Link href="/" className="text-lg font-semibold text-slate-900">
            Prospector Local
          </Link>
          <nav className="flex gap-6 text-sm font-medium text-slate-600">
            {NAV.map((item) => (
              <Link key={item.href} href={item.href} className="hover:text-slate-900">
                {item.label}
              </Link>
            ))}
          </nav>
        </div>
      </header>
      <main className="mx-auto max-w-7xl px-6 py-8">{children}</main>
    </div>
  );
}
