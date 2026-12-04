# Szkolny Kalendarz

Responsywna aplikacja webowa do publikowania i przeglądania wydarzeń szkolnych. Projekt zapewnia kalendarz roczny, widok listy wydarzeń oraz panel administracyjny dla pracowników szkoły.

## Funkcje

- przeglądanie wydarzeń według kategorii i zakresu dat,
- widok kalendarza oraz listy wydarzeń,
- dodawanie, edytowanie i usuwanie wydarzeń przez uprawnionych użytkowników,
- wydarzenia publiczne i prywatne dla wybranych klas lub odbiorców,
- osobne role: administrator i nauczyciel,
- uwierzytelnianie i kontrola dostępów przez Supabase,
- obsługa złożonego szkolnego harmonogramu, okresów praktyk i egzaminów,
- responsywny interfejs mobilny i desktopowy.

## Technologie

- [React 19](https://react.dev/) — interfejs użytkownika,
- [Vite 8](https://vite.dev/) — uruchamianie i budowanie aplikacji,
- [Bootstrap 5](https://getbootstrap.com/) — komponenty i układ strony,
- [Supabase](https://supabase.com/) — uwierzytelnianie, baza PostgreSQL i Row Level Security,
- [ESLint](https://eslint.org/) — statyczna analiza kodu,
- Node.js test runner — testy projektu.

## Wymagania

- Node.js **20 lub nowszy**,
- npm,
- konto i projekt Supabase.

## Instalacja i uruchomienie

1. Sklonuj repozytorium i przejdź do jego katalogu:

```bash
git clone https://github.com/Bojannn23/Kalendarz.git
cd Kalendarz
```

2. Zainstaluj zależności:

```bash
npm install
```

3. Skopiuj przykładowy plik środowiskowy:

```bash
cp .env.example .env.local
```

4. Uzupełnij zmienne środowiskowe opisane w sekcji **Konfiguracja Supabase**.

5. Uruchom aplikację w trybie deweloperskim:

```bash
npm run dev
```

Domyślnie Vite udostępni aplikację pod adresem podanym w terminalu, zazwyczaj `http://localhost:5173`.

## Konfiguracja Supabase

### 1. Utwórz projekt

Utwórz projekt Supabase, a następnie w ustawieniach projektu znajdź:

- **Project URL** — używany jako `VITE_SUPABASE_URL`,
- **Publishable key** — używany jako `VITE_SUPABASE_PUBLISHABLE_KEY`.

Dodaj te wartości do `.env.local`:

```dotenv
VITE_SUPABASE_URL=https://twoj-projekt.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=twoj-klucz-publishable
```

Plik `.env.local` jest ignorowany przez Git i nie powinien być publikowany w repozytorium.

Frontend używa wyłącznie klucza publicznego/publishable. Modyfikacje danych są kontrolowane przez polityki Row Level Security w bazie danych.

### 2. Uruchom migracje

W panelu Supabase otwórz **SQL Editor** i wykonaj wszystkie pliki z katalogu `supabase/migrations` w kolejności ich nazw, od najstarszej do najnowszej.

Migracje tworzą m.in.:

- szkoły, profile i klasy,
- kategorie oraz wydarzenia,
- uprawnienia oparte na rolach,
- polityki RLS,
- okresy praktyk i odbiorców,
- dane początkowe kalendarza.

### 3. Utwórz użytkownika

W Supabase przejdź do **Authentication → Users** i utwórz konto użytkownika. Publiczna rejestracja nie jest wymagana.

Następnie przypisz użytkownika do szkoły i nadaj mu rolę w tabeli `public.profiles`. Przykład dla administratora:

```sql
insert into public.profiles (id, school_id, full_name, role)
select auth_user.id,
       school.id,
       'Anna Kowalska',
       'admin'
from auth.users auth_user
cross join public.schools school
where auth_user.email = 'admin@twoja-szkola.pl'
  and school.slug = 'ZS4';
```

Rola `teacher` może zostać przypisana analogicznie:

```sql
'teacher'
```

Nauczyciele mogą zarządzać wydarzeniami prywatnymi zgodnie z politykami RLS skonfigurowanymi przez migracje. Administratorzy mogą zarządzać większym zakresem danych.

## Dostępne polecenia

```bash
npm run dev      # uruchom serwer deweloperski Vite
npm run build    # utwórz wersję produkcyjną w katalogu dist
npm run preview  # podejrzyj lokalnie zbudowaną wersję produkcyjną
npm run lint     # sprawdź kod narzędziem ESLint
npm test         # uruchom testy Node.js
```

## Struktura projektu

```text
.
├── src/
│   ├── App.jsx                 # główny komponent aplikacji
│   ├── main.jsx                # punkt wejścia React
│   ├── App.css                 # główne style aplikacji
│   ├── index.css               # style bazowe
│   ├── features/
│   │   └── calendar/           # kalendarz, widok listy i logika zdarzeń
│   └── shared/
│       ├── layouts/            # wspólne układy strony
│       └── lib/                # konfiguracja Supabase i narzędzia pomocnicze
├── supabase/
│   └── migrations/             # schemat bazy i migracje danych
├── public/                     # zasoby publiczne, jeśli są używane
├── .env.example                # przykładowa konfiguracja środowiska
├── package.json                # skrypty i zależności npm
└── vite.config.js              # konfiguracja Vite
```

## Build produkcyjny

```bash
npm run build
```

Pliki do wdrożenia zostaną wygenerowane w katalogu `dist`. Rezultatem może być dowolny statyczny hosting obsługujący aplikacje Vite/SPA.

Pamiętaj, aby ustawić zmienne `VITE_SUPABASE_URL` i `VITE_SUPABASE_PUBLISHABLE_KEY` również w środowisku produkcyjnym.

## Rozwiązywanie problemów

### Aplikacja pokazuje komunikat o braku konfiguracji

Sprawdź, czy:

- plik `.env.local` znajduje się w katalogu głównym projektu,
- nazwy zmiennych są poprawne,
- URL i publishable key pochodzą z właściwego projektu Supabase,
- serwer deweloperski został uruchomiony ponownie po zmianie zmiennych środowiskowych.

### Użytkownik nie widzi danych lub nie może edytować wydarzeń

Sprawdź, czy:

- wszystkie migracje zostały wykonane po kolei,
- konto ma rekord w tabeli `public.profiles`,
- rekord użytkownika ma poprawną wartość `role` i `school_id`,
- polityki RLS zostały poprawnie utworzone w bazie.

## Licencja

Licencja nie została jeszcze określona w tym repozytorium.
