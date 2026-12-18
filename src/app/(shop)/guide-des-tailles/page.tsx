import type { Metadata } from "next";
import { InfoPage } from "@/components/shop/info-page";

export const metadata: Metadata = { title: "Guide des tailles" };

// Tableau indicatif à remplacer par les mesures réelles de TAM.wear.
const WOMEN = [["XS", "80-84", "62-66", "86-90"], ["S", "84-88", "66-70", "90-94"], ["M", "88-94", "70-76", "94-100"], ["L", "94-100", "76-82", "100-106"], ["XL", "100-106", "82-88", "106-112"], ["XXL", "106-112", "88-96", "112-118"]];
const MEN = [["S", "88-94", "76-82"], ["M", "94-100", "82-88"], ["L", "100-106", "88-94"], ["XL", "106-112", "94-100"], ["XXL", "112-118", "100-108"]];

export default function Page() {
  return (
    <InfoPage title="Guide des tailles">
      <p>Mesures du corps en centimètres. Entre deux tailles, prenez la plus grande ou écrivez-nous sur WhatsApp.</p>
      <h2>Femme</h2>
      <table><thead><tr><th>Taille</th><th>Poitrine</th><th>Taille</th><th>Hanches</th></tr></thead>
        <tbody>{WOMEN.map((r) => <tr key={r[0]}>{r.map((c, i) => <td key={i}>{c}</td>)}</tr>)}</tbody></table>
      <h2>Homme</h2>
      <table><thead><tr><th>Taille</th><th>Poitrine</th><th>Tour de taille</th></tr></thead>
        <tbody>{MEN.map((r) => <tr key={r[0]}>{r.map((c, i) => <td key={i}>{c}</td>)}</tr>)}</tbody></table>
      <h2>Enfant</h2>
      <p>Les tailles enfant sont indiquées en âge (2 ans, 4 ans, 6 ans…). Pour un doute, envoyez-nous la taille et l&apos;âge de l&apos;enfant.</p>
    </InfoPage>
  );
}
