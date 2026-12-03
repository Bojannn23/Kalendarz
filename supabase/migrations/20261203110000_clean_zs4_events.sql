-- One-time cleanup; run before adding new events for ZS4.
begin;

delete from public.events event
using public.schools school
where event.school_id = school.id
  and school.slug = 'ZS4';

commit;
