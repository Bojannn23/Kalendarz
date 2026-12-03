import assert from 'node:assert/strict'
import test from 'node:test'
import {
  getCategoryColorHue,
  getMonthCalendarDays,
  getEventSelectionDate,
  isWeekend,
  toDateKey,
} from './calendar.js'

test('identifies Saturdays and Sundays as weekends', () => {
  assert.equal(isWeekend(new Date(2026, 10, 7)), true)
  assert.equal(isWeekend(new Date(2026, 10, 8)), true)
  assert.equal(isWeekend(new Date(2026, 10, 9)), false)
})

test('preserves the selected date for May 14 in the month grid', () => {
  const mayGrid = getMonthCalendarDays(new Date(2027, 4, 1))
  const mayFourteenth = mayGrid.find((date) => toDateKey(date) === '2027-05-14')

  assert.ok(mayFourteenth)
  assert.equal(toDateKey(mayFourteenth), '2027-05-14')
})

test('selects the clicked day of a multi-day event, falling back to its start date', () => {
  const event = { startDate: '2027-05-04' }

  assert.equal(getEventSelectionDate(event, '2027-05-14'), '2027-05-14')
  assert.equal(getEventSelectionDate(event), '2027-05-04')
})

test('gives exams a distinct color from the other event categories', () => {
  const examsHue = getCategoryColorHue('Egzaminy')

  assert.notEqual(examsHue, getCategoryColorHue('Organizacja'))
  assert.notEqual(examsHue, getCategoryColorHue('Spotkania'))
  assert.notEqual(examsHue, getCategoryColorHue('Uroczystości'))
  assert.notEqual(examsHue, getCategoryColorHue('Wycieczki'))
})
