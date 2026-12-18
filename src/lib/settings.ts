import { cache } from "react";
import { db, schema } from "@/db";

export const SETTING_DEFAULTS = {
  shopName: "TAM.wear",
  tagline: "Prêt-à-porter cousu au Sénégal",
  announcement: "Livraison partout au Sénégal",
  heroTitle: "La nouvelle collection",
  heroSubtitle: "Des pièces cousues avec soin, pensées pour être portées tous les jours.",
  heroImage: "/placeholders/hero.svg",
  whatsapp: "",
  contactEmail: "",
  contactPhone: "",
  address: "Dakar, Sénégal",
  instagram: "",
  tiktok: "",
  facebook: "",
  ownerNotifyPhone: "",
  ownerNotifyEmail: "",
  waveNumber: "",
  wavePaymentLink: "",
  orangeMoneyNumber: "",
  aboutText:
    "TAM.wear est une marque de prêt-à-porter sénégalaise. Chaque pièce est cousue avec soin pour les femmes, les hommes et les enfants.",
  returnsText:
    "Les échanges sont possibles sous 7 jours pour un article non porté, avec son étiquette. Contactez-nous sur WhatsApp pour organiser l'échange.",
} as const;

export type SettingKey = keyof typeof SETTING_DEFAULTS;
export type Settings = Record<SettingKey, string>;

export const getSettings = cache(async (): Promise<Settings> => {
  const rows = await db.select().from(schema.settings);
  const out: Record<string, string> = { ...SETTING_DEFAULTS };
  for (const r of rows) if (r.key in SETTING_DEFAULTS) out[r.key] = r.value;
  return out as Settings;
});

export function whatsappLink(number: string, text?: string) {
  const digits = number.replace(/\D/g, "");
  if (!digits) return null;
  const full = digits.length === 9 ? `221${digits}` : digits;
  return `https://wa.me/${full}${text ? `?text=${encodeURIComponent(text)}` : ""}`;
}
