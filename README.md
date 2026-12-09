# Cuisine du semi de Marrakech

Planificateur repas, courses, meal prep et pesées pour la préparation du semi-marathon de Marrakech (31 janvier 2027).

- Page statique servie par GitHub Pages (`index.html`).
- Données partagées en temps réel via Supabase (table `kv`, voir `setup.sql`), protégées par un compte famille unique.
- Réglages dans `config.js`.

## Run Cockpit (`cockpit/`)

Préparation course jour par jour (séances Nolio, lieux, douches, sac, genou, Jour J).
Servi sur `/cockpit/`, même compte Supabase et même table `kv` (clés préfixées `cockpit/`).
