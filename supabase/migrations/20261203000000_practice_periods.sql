create table public.practice_periods (
  id uuid primary key default gen_random_uuid(),
  school_id uuid not null references public.schools(id) on delete cascade,
  school_year_id uuid not null references public.school_years(id) on delete cascade,
  slug text not null,
  label text not null,
  start_date date not null,
  end_date date not null,
  classes text[] not null default '{}',
  created_at timestamptz not null default now(),
  constraint practice_period_dates_valid check (end_date >= start_date),
  constraint practice_period_school_year_slug_unique unique (school_year_id, slug)
);

create or replace function public.validate_practice_period_school_year()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  school_year_start date;
  school_year_end date;
begin
  select school_year.start_date, school_year.end_date
  into school_year_start, school_year_end
  from public.school_years school_year
  where school_year.id = new.school_year_id
    and school_year.school_id = new.school_id;

  if not found then
    raise exception 'Wybrany rok szkolny nie należy do tej szkoły.';
  end if;

  if new.start_date < school_year_start or new.end_date > school_year_end then
    raise exception 'Daty praktyk muszą mieścić się w roku szkolnym przypisanym do szkoły.';
  end if;
  return new;
end;
$$;

create trigger validate_practice_period_school_year_before_write
before insert or update of school_id, school_year_id, start_date, end_date
on public.practice_periods
for each row execute function public.validate_practice_period_school_year();

alter table public.practice_periods enable row level security;

create policy "Users can read practice periods in their school"
  on public.practice_periods for select to authenticated
  using (school_id = (select public.current_profile_school_id()));

grant select on public.practice_periods to authenticated;

insert into public.practice_periods (
  school_id, school_year_id, slug, label, start_date, end_date, classes
)
select
  school.id,
  school_year.id,
  seed.slug,
  seed.label,
  seed.start_date,
  seed.end_date,
  seed.classes
from public.schools school
join public.school_years school_year
  on school_year.school_id = school.id and school_year.label = '2026/2027'
cross join (
  values
    ('november', 'Listopad', date '2026-11-01', date '2026-11-30', array['4A', '4E', '5B (KZ)']::text[]),
    ('february', 'Luty', date '2027-02-01', date '2027-02-28', array['3EP', '3F']::text[]),
    ('april', 'Kwiecień', date '2027-04-01', date '2027-04-30', array['4DH', '4E', '4P']::text[])
) as seed(slug, label, start_date, end_date, classes)
where school.slug in ('sp24', 'ZS4')
on conflict (school_year_id, slug) do update set
  label = excluded.label,
  start_date = excluded.start_date,
  end_date = excluded.end_date,
  classes = excluded.classes;
