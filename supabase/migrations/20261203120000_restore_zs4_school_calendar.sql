begin;

update public.practice_periods period
set
  start_date = seed.start_date,
  end_date = seed.end_date,
  classes = seed.classes
from public.schools school
join public.school_years school_year
  on school_year.school_id = school.id
cross join (
  values
    ('november', date '2026-11-02', date '2026-11-27', array['4DH', '4E', '4P']::text[]),
    ('february', date '2027-02-01', date '2027-02-26', array['3EF', '3P']::text[]),
    ('april', date '2027-04-05', date '2027-04-29', array['4A', '4F', '5B II stopnia (1 KKZ)']::text[])
) as seed(slug, start_date, end_date, classes)
where school.slug = 'ZS4'
  and school_year.label = '2026/2027'
  and period.school_id = school.id
  and period.school_year_id = school_year.id
  and period.slug = seed.slug;

insert into public.events (
  school_id,
  school_year_id,
  title,
  description,
  category_id,
  audience_id,
  start_date,
  end_date,
  start_time,
  end_time,
  all_day,
  location,
  organizer
)
select
  school.id,
  school_year.id,
  seed.title,
  seed.description,
  category.id,
  audience.id,
  seed.start_date,
  seed.end_date,
  seed.start_time,
  seed.end_time,
  seed.all_day,
  seed.location,
  ''
from public.schools school
join public.school_years school_year
  on school_year.school_id = school.id
cross join (
  values
    ('Rozpoczęcie roku szkolnego', '', 'Uroczystości', 'Cała szkoła', date '2026-09-01', date '2026-09-01', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Akcja oddawania krwi', '', 'Organizacja', 'Cała szkoła', date '2026-09-10', date '2026-09-10', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dzień wolny od zajęć dydaktycznych – Wszystkich Świętych', '', 'Organizacja', 'Cała szkoła', date '2026-11-02', date '2026-11-02', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Rada klasyfikacyjna – klasy maturalne', '', 'Spotkania', 'Nauczyciele', date '2026-12-11', date '2026-12-11', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zakończenie I półrocza – klasy maturalne i II KKZ', '', 'Organizacja', 'Cała szkoła', date '2026-12-11', date '2026-12-11', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Przerwa bożonarodzeniowa', '', 'Organizacja', 'Cała szkoła', date '2026-12-23', date '2026-12-31', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Egzamin zawodowy – ELE.05, klasa 5DE (elektryk), II KKZ', '', 'Organizacja', 'Cała szkoła', date '2027-01-05', date '2027-01-05', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – ELM.05, klasa 5DE (elektryk)', '', 'Organizacja', 'Cała szkoła', date '2027-01-05', date '2027-01-05', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – ELM.04, klasa 5AH (automatyk)', '', 'Organizacja', 'Cała szkoła', date '2027-01-05', date '2027-01-05', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzaminy zawodowe – część pisemna, sesja zimowa', 'Klasy: 5DE, 5AH (automatyk), II KKZ. W tym egzaminy poprawkowe.', 'Organizacja', 'Cała szkoła', date '2027-01-07', date '2027-01-13', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzaminy zawodowe – poprawki, sesja zimowa', '', 'Organizacja', 'Cała szkoła', date '2027-01-07', date '2027-01-21', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Konsultacje – klasy maturalne · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2026-12-15', date '2026-12-15', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zebranie z rodzicami – godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2026-09-08', date '2026-09-08', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zebranie z rodzicami – klasy maturalne · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00. Odbiorcy: rodzice klas maturalnych.', 'Spotkania', 'Rodzice', date '2026-11-17', date '2026-11-17', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Konsultacje – klasy I–IV · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2026-11-17', date '2026-11-17', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dzień wolny od zajęć dydaktycznych – konferencja', '', 'Organizacja', 'Cała szkoła', date '2027-01-15', date '2027-01-15', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Rada klasyfikacyjna – pozostałe klasy', '', 'Spotkania', 'Nauczyciele', date '2027-01-15', date '2027-01-15', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zakończenie I półrocza – pozostałe klasy', '', 'Organizacja', 'Cała szkoła', date '2027-01-15', date '2027-01-15', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Egzaminy zawodowe – termin dodatkowy, sesja zimowa', '', 'Organizacja', 'Cała szkoła', date '2027-01-29', date '2027-01-29', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Ferie zimowe', '', 'Organizacja', 'Cała szkoła', date '2027-01-18', date '2027-01-31', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zebranie z rodzicami – klasy I–V · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2027-01-12', date '2027-01-12', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Przerwa wielkanocna', '', 'Organizacja', 'Cała szkoła', date '2027-03-25', date '2027-03-29', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zebranie z rodzicami – klasy maturalne · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00. Odbiorcy: rodzice klas maturalnych.', 'Spotkania', 'Rodzice', date '2027-03-23', date '2027-03-23', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Konsultacje – klasy I–V · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2027-03-23', date '2027-03-23', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Rada klasyfikacyjna – klasy maturalne', '', 'Spotkania', 'Nauczyciele', date '2027-04-23', date '2027-04-23', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dzień Otwarty Szkoły', 'Dzień bez zajęć dydaktycznych.', 'Uroczystości', 'Cała szkoła', date '2027-04-07', date '2027-04-07', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zakończenie zajęć dydaktycznych – klasy maturalne', '', 'Organizacja', 'Cała szkoła', date '2027-04-30', date '2027-04-30', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Egzaminy maturalne', 'Dni wolne od zajęć dydaktycznych 4–7 maja.', 'Organizacja', 'Cała szkoła', date '2027-05-04', date '2027-05-30', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dni wolne od zajęć dydaktycznych – egzaminy maturalne', '', 'Organizacja', 'Cała szkoła', date '2027-05-04', date '2027-05-07', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dzień wolny od zajęć dydaktycznych – po Bożym Ciele', '', 'Organizacja', 'Cała szkoła', date '2027-05-28', date '2027-05-28', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zebranie z rodzicami – klasy I–V · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2027-05-25', date '2027-05-25', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Konsultacje – klasy I–IV · godz. 17:00', 'Godzina rozpoczęcia według kalendarza szkoły: 17:00.', 'Spotkania', 'Rodzice', date '2027-05-25', date '2027-05-25', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Rada klasyfikacyjna – pozostałe klasy', '', 'Spotkania', 'Nauczyciele', date '2027-06-18', date '2027-06-18', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Dni wolne od zajęć dydaktycznych – egzaminy zawodowe', '', 'Organizacja', 'Cała szkoła', date '2027-06-10', date '2027-06-11', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Egzaminy zawodowe – część pisemna, sesja letnia', 'Klasy: 3EF (teleinformatyk), 3P, 4A, 4DH, 4E, 4F, 4P. W tym egzaminy poprawkowe.', 'Organizacja', 'Cała szkoła', date '2027-06-02', date '2027-06-10', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – ELM.01, klasa 4A · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-02', date '2027-06-21', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – ELM.02, klasa 4DH (elektronik) · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-02', date '2027-06-21', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – ELM.02, klasa 4E · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-02', date '2027-06-21', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – INF.04, klasa 4P · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-04', date '2027-06-05', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – INF.03, klasy 4F i 3P · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-08', date '2027-06-10', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – INF.07 · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-10', date '2027-06-13', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – INF.08, klasa 4DH (teleinformatyk) · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-11', date '2027-06-15', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – INF.02, klasa 5BF (informatyk) · poprawki', '', 'Organizacja', 'Cała szkoła', date '2027-06-11', date '2027-06-17', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzamin zawodowy – poprawki model D', '', 'Organizacja', 'Cała szkoła', date '2027-06-01', date '2027-06-01', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Egzaminy zawodowe – termin dodatkowy, sesja letnia', '', 'Organizacja', 'Cała szkoła', date '2027-06-29', date '2027-06-29', null::time, null::time, true, 'Miejsce według przydziału'),
    ('Zakończenie II półrocza – pozostałe klasy', '', 'Organizacja', 'Cała szkoła', date '2027-06-25', date '2027-06-25', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Przerwa wakacyjna', '', 'Organizacja', 'Cała szkoła', date '2027-06-26', date '2027-08-31', null::time, null::time, true, 'Zespół Szkół nr 4'),
    ('Zakończenie roku szkolnego', '', 'Organizacja', 'Cała szkoła', date '2027-08-31', date '2027-08-31', null::time, null::time, true, 'Zespół Szkół nr 4')
) as seed(title, description, category_name, audience_name, start_date, end_date, start_time, end_time, all_day, location)
join public.categories category
  on category.name = seed.category_name
join public.audiences audience
  on audience.name = seed.audience_name
where school.slug = 'ZS4'
  and school_year.label = '2026/2027'
  and not exists (
    select 1
    from public.events existing
    where existing.school_year_id = school_year.id
      and existing.title = seed.title
      and existing.start_date = seed.start_date
  );

commit;
