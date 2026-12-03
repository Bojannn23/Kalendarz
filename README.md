# Szkolny plan

Responsywna aplikacja do przeglądania kalendarza i zarządzania wydarzeniami szkolnymi. Projekt korzysta z React, Vite, Bootstrap 5 i istniejących zależności z `package.json`.

## Struktura

```text
src/
├── App.jsx
├── main.jsx
├── App.css
├── index.css
├── features/
│   └── calendar/      # kalendarz, lista, formularz i zapytania do Supabase
└── shared/
    ├── layouts/       # wspólny układ desktop/mobile
    └── lib/           # formatowanie dat i klient Supabase
supabase/
└── migrations/        # schemat bazy, dane początkowe i polityki RLS
```

Układy, breakpointy, formularze, przyciski, karty i tabele wykorzystują Bootstrap 5. Własny CSS w `App.css` odpowiada głównie za wygląd kalendarza, kolory kategorii i elementy charakterystyczne dla projektu.

## Uruchomienie

```sh
npm install
npm run dev
```

Polecenia `npm run build` i `npm run lint` służą odpowiednio do budowania i sprawdzania projektu. `npm test` uruchamia testy narzędziem wbudowanym w Node.js.

## Konfiguracja Supabase

1. Zależności Supabase są instalowane razem z pozostałymi przez `npm install`.
2. Skopiuj `.env.example` do `.env.local`. Wpisz adres projektu i klucz publishable z ustawień Supabase w zmiennych `VITE_SUPABASE_URL` oraz `VITE_SUPABASE_PUBLISHABLE_KEY`. `.env.local` jest ignorowany przez Git. Po zmianie zmiennych uruchom ponownie Vite.
3. W Supabase otwórz **SQL Editor** i wykonaj migracje z katalogu `supabase/migrations` w kolejności nazw. Pierwsza tworzy tabele, polityki Row Level Security (RLS) i przykładowe wydarzenia. Kolejne aktualizują role, prywatne wydarzenia, nazwę szkoły i polityki odczytu oraz wymuszają poprawność dat. Migracje dla ZS4 dodają odbiorców klas I–V i rodziców, a także praktyki i wydarzenia z kalendarza roku 2026/2027. Migracja `20261203110000_clean_zs4_events.sql` jest jednorazowa: usuwa wszystkie wydarzenia ZS4 ze wszystkich lat szkolnych. Nie uruchamiaj jej ponownie po dodaniu nowych wydarzeń. Migracja `20261203120000_restore_zs4_school_calendar.sql` uzupełnia plan roku szkolnego i poprawne zakresy praktyk. Święta ustawowe są generowane przez aplikację, nie są wierszami tabeli wydarzeń i pozostają niezależne od migracji czyszczącej. W istniejącej bazie wykonaj migracje, których jeszcze nie zastosowano.
4. Utwórz konto przez **Authentication → Users**. Publiczna rejestracja nie jest wymagana.
5. Przypisz konto do szkoły w SQL Editorze. Zastąp adres e-mail administratorem:

   ```sql
   insert into public.profiles (id, school_id, full_name, role)
   select auth_user.id, school.id, 'Anna Kowalska', 'admin'
   from auth.users auth_user
   cross join public.schools school
   where auth_user.email = 'admin@twoja-szkola.pl'
     and school.slug = 'ZS4';
   ```

   Kolejnych nauczycieli dodaj w ten sam sposób, zmieniając rolę na `teacher`. Nauczyciel może dodawać wydarzenia dla wybranych odbiorców/klas; widzi je tylko konto, które je utworzyło. Administratorzy dodają wydarzenia widoczne w całej szkole. Nie dodawaj edycji profilu ani zmiany roli po stronie klienta.
6. Uruchom `npm run dev` i zaloguj się utworzonym kontem.

Frontend używa wyłącznie klucza publishable. Uprawnienia do dodawania, edycji, usuwania i odczytu prywatnych wydarzeń wymuszają polityki RLS w bazie; role nie są przyznawane na podstawie stanu interfejsu. Klucza `service_role` nie wolno umieszczać w aplikacji.

Jeśli nie ma konfiguracji lub użytkownik nie ma profilu w szkole, aplikacja wyświetla komunikat zamiast atrap danych. Trwałość zapisów zależy od poprawnego uruchomienia migracji w projekcie Supabase.
