import type { Metadata } from "next";
import { InfoPage } from "@/components/shop/info-page";
import { getSettings } from "@/lib/settings";

export const metadata: Metadata = { title: "À propos" };

export default async function Page() {
  const s = await getSettings();
  return <InfoPage title="À propos"><p className="whitespace-pre-line">{s.aboutText}</p></InfoPage>;
}
