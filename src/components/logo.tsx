import Link from "next/link";
import { cn } from "@/lib/format";

/**
 * Logo provisoire en texte. Quand le logo de TAM.wear arrive :
 * déposer le fichier dans public/logo.svg et remplacer le <span> par
 * <Image src="/logo.svg" alt="TAM.wear" width={120} height={32} priority />.
 */
export function Logo({ className, href = "/" }: { className?: string; href?: string }) {
  return (
    <Link href={href} aria-label="TAM.wear, accueil" className={cn("inline-flex items-baseline font-serif tracking-tight", className)}>
      <span className="text-2xl font-semibold">TAM</span>
      <span className="text-2xl font-semibold text-accent">.</span>
      <span className="text-2xl font-light italic">wear</span>
    </Link>
  );
}
