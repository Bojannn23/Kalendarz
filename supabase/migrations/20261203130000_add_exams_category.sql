insert into public.categories (name, slug)
select 'Egzaminy', 'exams'
where not exists (
  select 1
  from public.categories
  where name = 'Egzaminy'
     or slug = 'exams'
);

update public.categories
set slug = 'exams'
where name = 'Egzaminy'
  and slug <> 'exams';

update public.events event
set category_id = exams.id
from public.schools school
join public.categories exams on exams.slug = 'exams'
where event.school_id = school.id
  and school.slug = 'ZS4'
  and event.title ilike 'Egzamin%';
