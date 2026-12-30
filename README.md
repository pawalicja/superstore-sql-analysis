Analiza danych sprzedażowych i rentowności zbioru danych **Superstore** wykonana w **PostgreSQL** (DBeaver). Celem projektu było zidentyfikowanie najbardziej i najmniej dochodowych kategorii oraz podkategorii, ocena wpływu rabatów na marżę oraz porównanie rzeczywistych wyników z założonymi celami marżowymi.

## Wykorzystane narzędzia i umiejętności
- **Baza danych:** PostgreSQL (`analytics_db`) uruchamiana w Dockerze
- **Klient SQL:** DBeaver
- **Kontrola wersji:** Git / GitHub
- **Zagadnienia SQL:** agregacje (`SUM`, `AVG`), `GROUP BY`, `ORDER BY`, `CTE` (`WITH`), funkcje okna (`RANK()`, `LAG()`, analiza YoY), `JOIN`, bezpieczne dzielenie (`NULLIF`), rzutowanie typów (`::numeric`, `ROUND`)
- **Wizualizacja i modelowanie:** Power BI Desktop (Power Query, relacje, miary DAX)

## Struktura repozytorium
- `superstore-analysis.sql` – zbiór zapytań analitycznych (rentowność, marże i rabaty po podkategoriach, porównanie kategorii z tabelą celów `category_targets`).
- `dashboard.png` - zrzut ekranu z interaktywnego dashboardu Power BI

## Kluczowe wnioski biznesowe
1. **Wysoka sprzedaż nie gwarantuje zysku (analiza podkategorii):**
   - Największe straty generują **Tables** (sprzedaż: `206 966`, zysk: `-17 725,50`), **Bookcases** (sprzedaż: `114 880`, zysk: `-3 472,55`) oraz **Supplies** (sprzedaż: `46 673,50`, zysk: `-1 189,10`).
   - Dla kontrastu najwyższą rentowność w czołówce dodatnich wyników osiągają m.in. **Phones** (zysk: `44 515,70`), **Chairs** (`26 590,20`) oraz **Storage** (`21 278,80`).

2. **Realizacja celów marżowych (`superstore` JOIN `category_targets`):**
   - **Furniture** najbardziej odstaje od założonego celu marży (cel: `10%`, marża rzeczywista: ok. `2,49%` przy sprzedaży `741 999,06` i zysku `18 451,28`).
   - **Technology** generuje największą sprzedaż (`836 155,44`) oraz zysk (`145 454,97`, marża ok. `17,39%`), przy celu `20%`.
   - **Office Supplies** osiąga sprzedaż `719 048,25` i zysk `122 490,79` (marża ok. `17,04%`), przekraczając założony cel `15%`.

## Power BI Dashboard
![Superstore Power BI Dashboard](dashboard.png)

## Kolejne kroki
- Dodatkowa analiza eksploracyjna w **Pythonie** (`pandas`).
