CREATE SEQUENCE IF NOT EXISTS order_number_seq START WITH 1 INCREMENT BY 1;
--> statement-breakpoint
INSERT INTO categories (name, slug, description, position) VALUES ('Femme','femme','Robes, ensembles et pièces du quotidien.',1),('Homme','homme','Chemises, boubous et pantalons.',2),('Enfant','enfant','Pour les petits, de 2 à 10 ans.',3) ON CONFLICT DO NOTHING;
--> statement-breakpoint
INSERT INTO delivery_zones (name, description, fee, delay, cod_allowed, position) VALUES ('Dakar','Plateau, Médina, Fann, Mermoz, Sacré-Cœur, Parcelles…',2000,'24 h',true,1),('Banlieue','Pikine, Guédiawaye, Keur Massar, Rufisque',2500,'24 à 48 h',true,2),('Régions','Thiès, Mbour, Saint-Louis, Kaolack et autres villes',3500,'2 à 4 jours',false,3);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Robe longue Awa','robe-longue-awa','Robe longue fluide, encolure ronde et manches trois-quarts. Coupe ample qui se porte au quotidien comme pour une cérémonie.','Coton imprimé. Lavage à 30 °C, à l''envers.',(SELECT id FROM categories WHERE slug='femme'),28000,32000,true,true,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'/placeholders/look-1.svg','Robe longue Awa, Terre cuite','Terre cuite',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'S','Terre cuite','#b4532a',7);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'M','Terre cuite','#b4532a',7);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'L','Terre cuite','#b4532a',7);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'XL','Terre cuite','#b4532a',4);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'/placeholders/look-2.svg','Robe longue Awa, Indigo','Indigo',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'S','Indigo','#2f4f8a',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'M','Indigo','#2f4f8a',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'L','Indigo','#2f4f8a',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-longue-awa'),'XL','Indigo','#2f4f8a',0);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Ensemble Fatou','ensemble-fatou','Ensemble haut et jupe portefeuille, ceinture à nouer.','Coton léger. Repassage doux.',(SELECT id FROM categories WHERE slug='femme'),35000,NULL,true,false,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'/placeholders/look-3.svg','Ensemble Fatou, Écru','Écru',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'S','Écru','#efe8da',3);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'M','Écru','#efe8da',3);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'L','Écru','#efe8da',0);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'/placeholders/look-4.svg','Ensemble Fatou, Noir','Noir',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'S','Noir','#1a1816',8);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'M','Noir','#1a1816',8);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-fatou'),'L','Noir','#1a1816',5);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Kimono Ndeye','kimono-ndeye','Kimono léger à porter ouvert sur une robe ou un jean.','Viscose. Lavage à la main.',(SELECT id FROM categories WHERE slug='femme'),22000,NULL,false,true,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='kimono-ndeye'),'/placeholders/look-5.svg','Kimono Ndeye, Sable','Sable',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='kimono-ndeye'),'TU','Sable','#d9c7a7',2);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Chemise Moussa','chemise-moussa','Chemise col officier, coupe droite, boutons nacrés.','Lin et coton. Lavage à 30 °C.',(SELECT id FROM categories WHERE slug='homme'),18000,NULL,true,true,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'/placeholders/look-6.svg','Chemise Moussa, Blanc','Blanc',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'M','Blanc','#ffffff',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'L','Blanc','#ffffff',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'XL','Blanc','#ffffff',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'XXL','Blanc','#ffffff',0);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'/placeholders/look-7.svg','Chemise Moussa, Kaki','Kaki',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'M','Kaki','#7a7a4f',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'L','Kaki','#7a7a4f',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'XL','Kaki','#7a7a4f',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='chemise-moussa'),'XXL','Kaki','#7a7a4f',3);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Boubou Alioune','boubou-alioune','Boubou deux pièces, broderie ton sur ton au col.','Bazin. Nettoyage à sec conseillé.',(SELECT id FROM categories WHERE slug='homme'),45000,52000,false,true,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'/placeholders/look-8.svg','Boubou Alioune, Bleu nuit','Bleu nuit',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'M','Bleu nuit','#1f2a44',4);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'L','Bleu nuit','#1f2a44',4);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'XL','Bleu nuit','#1f2a44',1);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'/placeholders/look-1.svg','Boubou Alioune, Gris','Gris',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'M','Gris','#8a8a8a',7);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'L','Gris','#8a8a8a',7);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='boubou-alioune'),'XL','Gris','#8a8a8a',4);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Pantalon Ibou','pantalon-ibou','Pantalon large à taille élastiquée, poches côté.','Coton épais.',(SELECT id FROM categories WHERE slug='homme'),15000,NULL,true,false,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='pantalon-ibou'),'/placeholders/look-2.svg','Pantalon Ibou, Noir','Noir',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='pantalon-ibou'),'M','Noir','#1a1816',3);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='pantalon-ibou'),'L','Noir','#1a1816',3);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='pantalon-ibou'),'XL','Noir','#1a1816',0);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Robe Khady enfant','robe-khady-enfant','Petite robe à volants pour les fêtes et le quotidien.','Coton doux. Lavage à 30 °C.',(SELECT id FROM categories WHERE slug='enfant'),12000,NULL,true,false,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'/placeholders/look-3.svg','Robe Khady enfant, Rose','Rose',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'2 ans','Rose','#e7a9b5',8);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'4 ans','Rose','#e7a9b5',8);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'6 ans','Rose','#e7a9b5',8);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'8 ans','Rose','#e7a9b5',5);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'/placeholders/look-4.svg','Robe Khady enfant, Jaune','Jaune',1);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'2 ans','Jaune','#e3b93b',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'4 ans','Jaune','#e3b93b',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'6 ans','Jaune','#e3b93b',2);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='robe-khady-enfant'),'8 ans','Jaune','#e3b93b',0);
--> statement-breakpoint
INSERT INTO products (name, slug, description, details, category_id, price, compare_at_price, is_new, is_featured, published, is_demo) VALUES ('Ensemble Modou enfant','ensemble-modou-enfant','Ensemble tunique et pantalon pour garçon.','Coton.',(SELECT id FROM categories WHERE slug='enfant'),14000,16000,false,false,true,true);
--> statement-breakpoint
INSERT INTO product_images (product_id, url, alt, color, position) VALUES ((SELECT id FROM products WHERE slug='ensemble-modou-enfant'),'/placeholders/look-5.svg','Ensemble Modou enfant, Vert','Vert',0);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-modou-enfant'),'4 ans','Vert','#3f6b4a',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-modou-enfant'),'6 ans','Vert','#3f6b4a',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-modou-enfant'),'8 ans','Vert','#3f6b4a',6);
--> statement-breakpoint
INSERT INTO variants (product_id, size, color, color_hex, stock) VALUES ((SELECT id FROM products WHERE slug='ensemble-modou-enfant'),'10 ans','Vert','#3f6b4a',3);
