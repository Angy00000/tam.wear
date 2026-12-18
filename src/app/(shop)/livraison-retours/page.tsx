import type { Metadata } from "next";
import { asc, eq } from "drizzle-orm";
import { db, schema } from "@/db";
import { InfoPage } from "@/components/shop/info-page";
import { getSettings } from "@/lib/settings";
import { formatPrice } from "@/lib/format";

export const metadata: Metadata = { title: "Livraison et retours" };

export default async function Page() {
  const [s, zones] = await Promise.all([
    getSettings(),
    db.select().from(schema.deliveryZones).where(eq(schema.deliveryZones.active, true)).orderBy(asc(schema.deliveryZones.position)),
  ]);
  return (
    <InfoPage title="Livraison et retours">
      <p>Nous livrons partout au Sénégal. Le tarif dépend de votre zone et s&apos;affiche avant la validation de la commande.</p>
      {zones.length ? (
        <table>
          <thead><tr><th>Zone</th><th>Délai</th><th>Tarif</th></tr></thead>
          <tbody>{zones.map((z) => <tr key={z.id}><td>{z.name}{z.description ? <span className="block text-sm text-stone">{z.description}</span> : null}</td><td>{z.delay}</td><td>{formatPrice(z.fee)}</td></tr>)}</tbody>
        </table>
      ) : null}
      <h2>Échanges et retours</h2>
      <p className="whitespace-pre-line">{s.returnsText}</p>
    </InfoPage>
  );
}
