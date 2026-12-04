# 📅 Szkolny Kalendarz

<div align="center">

**Nowoczesna aplikacja webowa do planowania i publikowania wydarzeń szkolnych**

[![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=white)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite&logoColor=white)](https://vite.dev/)
[![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3FCF8E?logo=supabase&logoColor=white)](https://supabase.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5-7952B3?logo=bootstrap&logoColor=white)](https://getbootstrap.com/)

</div>

Responsywna aplikacja do przeglądania kalendarza szkolnego i zarządzania wydarzeniami. Umożliwia wyświetlanie harmonogramu, przeglądanie wydarzeń według kategorii oraz edycję danych przez uprawnionych pracowników szkoły.

---

## ✨ Funkcje

- 📆 **Widok kalendarza** — czytelne prezentowanie wydarzeń szkolnych według dat.
- 📝 **Widok listy** — przeglądanie wydarzeń w formie uporządkowanej listy.
- ➕ **Zarządzanie wydarzeniami** — tworzenie, edytowanie i usuwanie wydarzeń przez administratorów i nauczycieli.
- 🏷️ **Kategorie i odbiorcy** — przypisywanie kategorii oraz zakresu, np. całej szkole, rodzicom lub konkretnej klasie.
- 🔒 **Wydarzenia prywatne i publiczne** — odpowiednie zakresy widoczności opierające się na rolach i profilach użytkowników.
- 👥 **Role użytkowników** — osobne uprawnienia dla administratora i nauczyciela.
- 🔐 **Logowanie i bezpieczeństwo** — uwierzytelnianie oraz kontrola danych przez Supabase i polityki Row Level Security.
- 🏫 **Okresy praktyk i egzaminów** — obsługa specjalnych elementów szkolnego harmonogramu.
- 📱 **Responsywność** — dopasowanie interfejsu do ekranów komputerów, tabletów i telefonów.

---

## 🛠️ Technologie

- [React 19](https://react.dev/) — budowa interfejsu użytkownika
- [Vite 8](https://vite.dev/) — serwer deweloperski i bundlowanie
- [Bootstrap 5](https://getbootstrap.com/) — komponenty i responsywny układ
- [Supabase](https://supabase.com/) — PostgreSQL, uwierzytelnianie i RLS
- [ESLint](https://eslint.org/) — analiza jakości kodu
- Node.js test runner — testy jednostkowe

---

## ✅ Wymagania

Przed uruchomieniem projektu upewnij się, że masz:

- **Node.js 20 lub nowszy**
- **npm**
- konto i projekt **Supabase**

---

## 🚀 Instalacja i uruchomienie

### 1. Sklonuj repozytorium

```bash
git clone https://github.com/Bojannn23/Kalendarz.git
cd Kalendarz
```

### 2. Zainstaluj zależności

```bash
npm install
```

### 3. Skonfiguruj zmienne środowiskowe

```bash
cp .env.example .env.local
```

Następnie uzupełnij plik `.env.local` zgodnie z instrukcją [Konfiguracja Supabase](#-konfiguracja-supabase).

### 4. Uruchom aplikację

```bash
npm run dev
```

Vite uruchomi aplikację pod adresem wyświetlonym w terminalu, zwykle:

👉 **http://localhost:5173**

---

## 🔧 Konfiguracja Supabase

### 1. Utwórz projekt

Utwórz projekt w [panelu Supabase](https://supabase.com/dashboard), a następnie znajdź:

- **Project URL** — wartość dla `VITE_SUPABASE_URL`
- **Publishable key** — wartość dla `VITE_SUPABASE_PUBLISHABLE_KEY`

Dodaj dane do `.env.local`:

```dotenv
VITE_SUPABASE_URL=https://twoj-projekt.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=twoj-klucz-publishable
```

> [!IMPORTANT]
> Plik `.env.local` jest ignorowany przez Git i nie należy go publikować. Frontend używa wyłącznie klucza publicznego/publishable, a uprawnienia są egzekwowane przez polityki RLS.

### 2. Uruchom migracje

W Supabase otwórz **SQL Editor** i wykonaj wszystkie pliki z katalogu:

```text
supabase/migrations/
```

Uruchom migracje po kolei — od najstarszej do najnowszej.

Migracje przygotowują:

- 🏫 szkoły i lata szkolne,
- 👤 profile użytkowników i role,
- 🏷️ kategorie i odbiorców,
- 📅 wydarzenia i dane początkowe,
- 🔒 polityki Row Level Security,
- 🎓 okresy praktyk i specjalne klasy odbiorców,
- ✅ reguły poprawności dat wydarzeń.

### 3. Utwórz użytkownika

Przejdź do:

```text
Supabase → Authentication → Users → Add user
```

Publiczna rejestracja nie jest wymagana — konto można utworzyć bezpośrednio w panelu Supabase.

### 4. Przypisz profil i rolę

Dodaj użytkownika do szkoły i przypisz mu rolę `admin`:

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

Dostępne role:

- `admin` — może zarządzać wydarzeniami i danymi szkoły zgodnie z politykami RLS,
- `teacher` — może zarządzać swoimi wydarzeniami i dostępem do danych zgodnie z konfiguracją bazy,
- `viewer` — może przeglądać dane, do których przyznano mu dostęp.

> [!NOTE]
> Rola jest pobierana z tabeli `public.profiles`, a nie z danych po stronie przeglądarki.

### 5. Zaloguj się w aplikacji

Po uruchomieniu aplikacji zaloguj się kontem utworzonym w Supabase. Komunikat o błędzie konfiguracji lub braku profilu oznacza, że trzeba uzupełnić zmienne środowiskowe albo rekord użytkownika w bazie.

---

## 📦 Dostępne polecenia

| Polecenie | Opis |
|---|---|
| `npm run dev` | Uruchamia serwer deweloperski Vite |
| `npm run build` | Tworzy wersję produkcyjną w katalogu `dist` |
| `npm run preview` | Uruchamia lokalny podgląd wersji produkcyjnej |
| `npm run lint` | Sprawdza kod narzędziem ESLint |
| `npm test` | Uruchamia testy Node.js |

---

## 🗂️ Struktura projektu

```text
.
├── src/
│   ├── App.jsx                 # główny komponent aplikacji
│   ├── main.jsx                # punkt wejścia React
│   ├── App.css                 # główne style aplikacji
│   ├── index.css               # style bazowe
│   ├── features/
│   │   └── calendar/           # kalendarz, lista i zarządzanie wydarzeniami
│   └── shared/
│       ├── layouts/            # wspólne układy desktop/mobile
│       └── lib/                # konfiguracja Supabase i narzędzia pomocnicze
├── supabase/
│   └── migrations/             # schemat bazy i migracje danych
├── .env.example                # przykładowa konfiguracja środowiska
├── package.json                # skrypty i zależności npm
└── vite.config.js              # konfiguracja Vite
```

---

## 🌐 Build produkcyjny

```bash
npm run build
```

Gotowe pliki zostaną wygenerowane w katalogu:

```text
dist/
```

Po zbudowaniu aplikację można wdrożyć na dowolny hosting statyczny obsługujący aplikacje Vite/SPA.

> [!NOTE]
> Pamiętaj, aby skonfigurować `VITE_SUPABASE_URL` i `VITE_SUPABASE_PUBLISHABLE_KEY` również w środowisku produkcyjnym.

---

## 🩺 Rozwiązywanie problemów

### ⚠️ Aplikacja pokazuje komunikat o braku konfiguracji

Sprawdź, czy:

- [ ] plik `.env.local` znajduje się w katalogu głównym projektu,
- [ ] nazwy zmiennych są poprawne,
- [ ] URL i klucz pochodzą z właściwego projektu Supabase,
- [ ] serwer deweloperski został uruchomiony ponownie po zmianie zmiennych.

### 🔐 Użytkownik nie widzi danych lub nie może edytować wydarzeń

Sprawdź, czy:

- [ ] wszystkie migracje zostały wykonane po kolei,
- [ ] konto ma rekord w tabeli `public.profiles`,
- [ ] profil ma poprawną wartość `role` i `school_id`,
- [ ] polityki RLS zostały poprawnie utworzone,
- [ ] użytkownik należy do właściwej szkoły.

---

## 📄 Licencja

Licencja nie została jeszcze określona w tym repozytorium.
