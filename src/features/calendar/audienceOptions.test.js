import test from 'node:test'
import assert from 'node:assert/strict'
import { getSchoolAudiences } from './audienceOptions.js'

const audiences = [
  { id: 'all', name: 'Cała szkoła' },
  { id: 'one', name: 'Klasy I' },
  { id: 'five', name: 'Klasy V' },
  { id: 'old', name: 'Rodzice klas I–VIII' },
  { id: 'parents', name: 'Rodzice' },
]

test('uses technical-school audiences for ZS4', () => {
  assert.deepEqual(getSchoolAudiences('ZS4', audiences), [
    { id: 'all', name: 'Cała szkoła' },
    { id: 'one', name: 'Klasy I' },
    { id: 'five', name: 'Klasy V' },
    { id: 'parents', name: 'Rodzice' },
  ])
})

test('keeps the configured audiences for other schools', () => {
  assert.equal(getSchoolAudiences('another-school', audiences), audiences)
})
