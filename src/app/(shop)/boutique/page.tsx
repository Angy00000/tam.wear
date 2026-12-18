import type { Metadata } from "next";
import { CatalogView, type SearchParams } from "@/components/shop/catalog-view";

export const metadata: Metadata = { title: "Boutique", description: "Tous les vêtements TAM.wear : femmes, hommes et enfants." };

export default async function BoutiquePage({ searchParams }: { searchParams: Promise<SearchParams> }) {
  const sp = await searchParams;
  const title = sp.promo === "1" ? "Promotions" : sp.nouveau === "1" ? "Nouveautés" : "La boutique";
  return <CatalogView searchParams={sp} title={title} />;
}
