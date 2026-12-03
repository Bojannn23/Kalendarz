update public.schools
set slug = 'ZS4'
where slug = 'sp24'
  and not exists (
    select 1
    from public.schools existing
    where existing.slug = 'ZS4'
  );

insert into public.audiences (name)
values
  ('Klasy I'),
  ('Klasy II'),
  ('Klasy III'),
  ('Klasy IV'),
  ('Klasy V'),
  ('Rodzice')
on conflict (name) do nothing;
