import Link from "next/link";
import { ArrowRight, MessageCircle, RefreshCw, Truck, Wallet } from "lucide-react";
import { ProductImage } from "@/components/product-image";
import { ProductCard } from "@/components/shop/product-card";
import { getCategories, listProducts, type ProductCard as Card } from "@/lib/catalog";
import { getSettings } from "@/lib/settings";

function Row({ title, eyebrow, href, items }: { title: string; eyebrow: string; href: string; items: Card[] }) {
  if (!items.length) return null;
  return (
    <section className="container-page mt-20">
      <div className="mb-8 flex items-end justify-between gap-4">
        <div>
          <p className="eyebrow">{eyebrow}</p>
          <h2 className="mt-2 font-serif text-3xl sm:text-4xl">{title}</h2>
        </div>
        <Link href={href} className="hidden items-center gap-1 text-sm font-medium hover:text-accent sm:inline-flex">Tout voir <ArrowRight size={16} /></Link>
      </div>
      <div className="grid grid-cols-2 gap-x-4 gap-y-10 lg:grid-cols-4">
        {items.map((p) => <ProductCard key={p.id} product={p} />)}
      </div>
      <Link href={href} className="btn-outline mt-8 w-full sm:hidden">Tout voir</Link>
    </section>
  );
}

export default async function HomePage() {
  const [s, cats, fresh, featured, promos] = await Promise.all([
    getSettings(),
    getCategories(),
    listProducts({ isNew: true, limit: 4 }),
    listProducts({ featured: true, limit: 4 }),
    listProducts({ promo: true, limit: 4 }),
  ]);
  const tops = cats.filter((c) => !c.parentId);
  const newest = fresh.items.length ? fresh.items : (await listProducts({ limit: 4 })).items;

  return (
    <>
      <section className="relative">
        <div className="relative h-[78svh] min-h-[480px] w-full overflow-hidden bg-sand">
          <ProductImage src={s.heroImage} alt="" fill priority sizes="100vw" className="object-cover" />
          <div className="absolute inset-0 bg-gradient-to-t from-ink/60 via-ink/10 to-transparent" />
          <div className="container-page absolute inset-x-0 bottom-0 pb-14 text-cream">
            <p className="eyebrow !text-cream/80">{s.tagline}</p>
            <h1 className="mt-3 max-w-2xl font-serif text-5xl leading-[1.05] sm:text-6xl lg:text-7xl">{s.heroTitle}</h1>
            <p className="mt-4 max-w-lg text-base text-cream/90 sm:text-lg">{s.heroSubtitle}</p>
            <div className="mt-8 flex flex-wrap gap-3">
              <Link href="/boutique" className="btn bg-cream text-ink hover:bg-accent hover:text-cream">Découvrir la boutique</Link>
              <Link href="/boutique?nouveau=1" className="btn border border-cream text-cream hover:bg-cream hover:text-ink">Nouveautés</Link>
            </div>
          </div>
        </div>
      </section>

      {tops.length ? (
        <section className="container-page mt-16">
          <div className="no-scrollbar -mx-4 flex snap-x gap-4 overflow-x-auto px-4 sm:mx-0 sm:grid sm:grid-cols-3 sm:px-0">
            {tops.map((c) => (
              <Link key={c.id} href={`/categorie/${c.slug}`} className="group relative aspect-[4/5] w-[70%] shrink-0 snap-start overflow-hidden rounded-2xl bg-sand sm:w-auto">
                <ProductImage src={`/placeholders/categorie-${["femme", "homme", "enfant"].includes(c.slug) ? c.slug : "femme"}.svg`} alt="" fill sizes="(min-width: 640px) 33vw, 70vw" className="object-cover transition duration-500 group-hover:scale-[1.03]" />
                <div className="absolute inset-x-0 bottom-0 flex items-center justify-between p-5">
                  <span className="font-serif text-3xl">{c.name}</span>
                  <ArrowRight className="transition group-hover:translate-x-1" />
                </div>
              </Link>
            ))}
          </div>
        </section>
      ) : null}

      <Row eyebrow="Nouveautés" title="Les dernières pièces" href="/boutique?nouveau=1" items={newest} />
      <Row eyebrow="Populaires" title="Les préférées de nos clientes" href="/boutique" items={featured.items} />
      <Row eyebrow="Offres" title="Promotions en cours" href="/boutique?promo=1" items={promos.items} />

      <section className="container-page mt-24">
        <div className="grid gap-6 rounded-3xl bg-sand p-8 sm:grid-cols-2 lg:grid-cols-4 lg:p-10">
          {[
            { icon: Truck, t: "Livraison partout au Sénégal", d: "Tarif selon votre zone, affiché avant de valider." },
            { icon: Wallet, t: "Wave, Orange Money ou à la livraison", d: "Choisissez le paiement qui vous arrange." },
            { icon: RefreshCw, t: "Échange possible", d: "Une taille qui ne va pas ? On trouve une solution." },
            { icon: MessageCircle, t: "Une question ?", d: "Écrivez-nous sur WhatsApp, on répond vite." },
          ].map(({ icon: Icon, t, d }) => (
            <div key={t} className="flex gap-4">
              <Icon className="mt-0.5 shrink-0 text-accent" size={22} />
              <div>
                <p className="font-semibold">{t}</p>
                <p className="mt-1 text-sm text-stone">{d}</p>
              </div>
            </div>
          ))}
        </div>
      </section>
    </>
  );
}
