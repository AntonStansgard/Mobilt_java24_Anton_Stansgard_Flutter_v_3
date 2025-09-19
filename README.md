#  KalenderApp

Min app är en enkel kalender- och todo-app byggd med **Flutter**, som fungerar både på Android och webben.  
Användaren kan lägga till aktiviteter för specifika veckodagar och se dem i en lista samt rensa alla aktiviteter för en dag.

---

## Funktioner
- Lägg till aktiviteter för valfri veckodag
- Spara data lokalt med **SharedPreferences** (fungerar både på Android och webben)
- Visa aktiviteter grupperade per dag med `ExpansionTile`
- Rensa aktiviteter för en specifik dag
- Navigera mellan sidor med `Navigator.push`

---

## Teknologi
- **Flutter** (Dart)
- **SharedPreferences** för att lagra data
- Widgets som `TextField`, `ElevatedButton`, `ExpansionTile`
- Anpassad appikon och favicon för webben

---

## Skillnader mellan Android och Web
- På Android sparas datan i enhetens filsystem och finns kvar även efter att appen stängts.
- På webben används `localStorage` vilket kan rensas manuellt i webbläsaren.
- Layouten justeras automatiskt på webben för att passa större skärmar.

---

## Installation & Körning

1. Klona projektet
2.Installera beroenden
flutter pub get.

3. Kör på webben eller fysisk mobil.

## Rapport 
Mitt projekt är en kalenderapp som fungerar på både Android och för webben. Jag använde flera Flutter-widgets som tex TextField, ElevatedButton och ExpansionTile för ett interaktivt gränssnitt. För att navigera mellan sidorna använder jag mig av Navigator.push, som fungerar identiskt på båda plattformarna. När användaren skriver in en aktivitet så sker den lagringen med hjälp av shared_preferences. På Android sparas datan i enhetens filsystem och finns kvar även efter att appen stängts. På webben använder Flutter localStorage, vilket betyder att datan sparas i webbläsaren men kan försvinna om användaren rensar sin cache, det är en förbättring jag hade gjort ifall jag hade haft mer tid på uppgiften. För att ta bort enskilda dagars aktiviteter använder jag setState() som dynamiskt uppdaterar användarens val.UI:t skiljer sig också något – på webben anpassas layouten efter större skärm och ger den en mer webbplats känsla,medan Android-appen är skapat för portrait-läge. 



  
