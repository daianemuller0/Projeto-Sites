import type { Metadata } from "next";

// Página pública do site gerado. Na Fase 3 ela vai carregar o HTML do Demo
// pelo slug, incrementar as visualizações e injetar o HTML completo.
// Sempre noindex para não competir com o perfil/site real da empresa.
export const metadata: Metadata = {
  robots: { index: false, follow: false },
};

export default async function DemoPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;

  return (
    <div className="flex min-h-screen items-center justify-center bg-slate-50 p-10 text-center">
      <div>
        <h1 className="text-xl font-semibold text-slate-900">Demo: {slug}</h1>
        <p className="mt-2 text-slate-600">
          Placeholder (Fase 0). O site gerado será servido aqui na Fase 3.
        </p>
      </div>
    </div>
  );
}
