# TAM.wear

Boutique en ligne de la marque TAM.wear : catalogue, panier, commande avec livraison par zones au Sénégal, paiement à la livraison ou par Wave et Orange Money, comptes clients et espace de gestion.

## Technique

- Next.js 16 (App Router, TypeScript), Tailwind CSS 4
- Postgres chez Neon, accès avec Drizzle ORM
- Hébergement Vercel, photos dans Vercel Blob

## Démarrer en local

```bash
cp .env.example .env.local   # puis remplir DATABASE_URL, AUTH_SECRET, SETUP_TOKEN
npm install
npm run dev
```

## Base de données

Le schéma est dans `src/db/schema.ts`. Après une modification :

```bash
npm run db:generate   # crée la migration SQL dans drizzle/
npm run db:migrate    # l'applique sur la base de DATABASE_URL
```

La migration `0001_seed_demo.sql` ajoute les catégories, trois zones de livraison d'exemple et 8 produits de démonstration (avec des visuels provisoires). Les produits de démo se suppriment en un clic depuis le tableau de bord.

## Premier accès à l'administration

1. Ouvrir `/admin/installation`.
2. Si la variable `SETUP_EMAIL` est définie dans Vercel, seule cette adresse peut créer le compte, sans code. Sinon, saisir le code `SETUP_TOKEN`. Puis le nom, l'e-mail et le mot de passe.
3. Ce premier compte est « propriétaire ». Les autres accès se créent ensuite dans Réglages.

La page d'installation ne fonctionne que tant qu'aucun compte n'existe. Une fois le compte créé, `SETUP_EMAIL` peut être supprimée de Vercel.

## Paiements

- **À la livraison** : toujours proposé (désactivable par zone).
- **Wave et Orange Money, mode manuel** : apparaissent dès que les numéros marchands sont remplis dans Réglages. Le client paie, saisit la référence de transaction, et la commande passe « à vérifier ». La propriétaire confirme dans la fiche commande après avoir vu l'argent arriver.
- **Wave automatique** : prêt dans le code (`src/lib/payments/wave.ts`, webhook `/api/webhooks/wave`), activé quand `WAVE_API_KEY` et `WAVE_WEBHOOK_SECRET` sont définis. Le webhook vérifie la signature, refuse les doublons et relit la session chez Wave avant de valider.
- Les montants sont toujours recalculés côté serveur ; le stock est décompté dans une transaction.

## Notifications

À chaque commande, `src/lib/notify.ts` prévient la propriétaire par WhatsApp (API Cloud de Meta, modèle de message validé requis) et par e-mail (Resend), si ces services sont configurés. Chaque envoi est journalisé dans la fiche commande.

Modèle WhatsApp attendu (`WHATSAPP_TEMPLATE`), 6 paramètres dans cet ordre : numéro de commande, client et téléphone, articles, total, moyen de paiement, adresse de livraison.

## Identité visuelle

Charte provisoire en attendant le logo :
- couleurs dans `src/app/globals.css` (`--color-accent` en priorité) ;
- logo texte dans `src/components/logo.tsx` (remplacer par `public/logo.svg`) ;
- visuels provisoires dans `public/placeholders/`.
