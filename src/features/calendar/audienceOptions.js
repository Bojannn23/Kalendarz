const technicalSchoolAudienceNames = new Set([
  'Cała szkoła',
  'Klasy I',
  'Klasy II',
  'Klasy III',
  'Klasy IV',
  'Klasy V',
  'Nauczyciele',
  'Rodzice',
  'Samorząd uczniowski',
])

export function getSchoolAudiences(schoolSlug, audiences) {
  if (schoolSlug !== 'ZS4') return audiences
  return audiences.filter((audience) => technicalSchoolAudienceNames.has(audience.name))
}
