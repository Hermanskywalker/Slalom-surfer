# Slalom Surfer Online

Mobilvenleg nettversjon med eigne rundar på kvar telefon, ligakode og felles poengtavle. Dette er ein asynkron veneliga: alle spelar kvar for seg, og beste poengsum blir vist i tabellen. Det er ikkje ein samtidig fleirspelar-race.

## 1. Opprett gratis database i Supabase
1. Gå til https://supabase.com og opprett eit prosjekt.
2. Opne **SQL Editor** i prosjektet, vel **New query**.
3. Lim inn alt frå `supabase-schema.sql` og trykk **Run**.
4. Gå til **Project Settings → API** (eller **Data API** i nyare grensesnitt).
5. Kopier **Project URL** og **anon/public key**. Bruk aldri `service_role`-nøkkelen i nettlesaren.

## 2. Kople spelet til databasen
Opne `index.html` i ein teksteditor og finn desse linjene øvst i JavaScript-delen:

```js
const SUPABASE_URL = 'LIM_INN_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'LIM_INN_SUPABASE_ANON_KEY';
```

Byt ut tekstane med Project URL og anon/public key frå Supabase. Lagre fila.

## 3. Publiser gratis på nett med Netlify
1. Gå til https://app.netlify.com/drop
2. Dra heile mappa `slalom-surfer-online` inn på sida (eller pakk ut ZIP-fila først).
3. Netlify lagar ei offentleg nettadresse. Opne adressa på mobilen.
4. Del nettadressa med venene dine. Ein person opprettar liga og sender dei seks teikna i ligakoden til dei andre.

Alternativt kan du bruke GitHub Pages: last opp `index.html` som `index.html` i eit repository, aktiver Pages under Settings → Pages.

## Viktig om poeng og tryggleik
Denne første nettversjonen brukar anonym spelar-ID i nettlesaren og klientinnsendte poeng. Ho passar for ei privat veneliga med uformell konkurranse. Ein teknisk brukar kan manipulere poeng eller lage fleire identitetar. For ei offentleg/seriøs liga bør ein leggje til innlogging og server-side kontroll av rundar og poeng.
