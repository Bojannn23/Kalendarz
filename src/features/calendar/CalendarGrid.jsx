import {
  formatMonth,
  formatShortDate,
  getMonthCalendarDays,
  isWeekend,
  toDateKey,
} from '../../shared/lib/calendar.js'
import { getPolishStatutoryHolidays } from '../../shared/lib/polishHolidays.js'
import MonthNavigation from './MonthNavigation.jsx'

const weekdays = ['Pon', 'Wt', 'Śr', 'Czw', 'Pt', 'Sob', 'Niedz']

function formatDateRange(startDate, endDate) {
  const formattedStart = formatShortDate(startDate)
  return startDate === endDate
    ? formattedStart
    : `${formattedStart} – ${formatShortDate(endDate)}`
}

function CalendarGrid({
  currentMonth,
  schoolYear,
  selectedDate,
  events,
  practicePeriods,
  eventColorHues,
  today,
  monthTransitionDirection,
  onMonthChange,
  onDateSelect,
  onEventSelect,
}) {
  const days = getMonthCalendarDays(currentMonth)
  const holidaysByDate = new Map(
    getPolishStatutoryHolidays(schoolYear.start_date, schoolYear.end_date)
      .map((holiday) => [holiday.dateKey, holiday]),
  )
  const monthStart = toDateKey(new Date(currentMonth.getFullYear(), currentMonth.getMonth(), 1))
  const monthEnd = toDateKey(new Date(currentMonth.getFullYear(), currentMonth.getMonth() + 1, 0))
  const monthPracticePeriods = practicePeriods.filter(
    (period) => period.startDate <= monthEnd && period.endDate >= monthStart,
  )
  const monthHolidays = [...holidaysByDate.values()]
    .filter((holiday) => holiday.dateKey >= monthStart && holiday.dateKey <= monthEnd)
  const monthDaysOff = events.filter((event) => (
    /woln|ferie|przerwa|bez zajęć/i.test(`${event.title} ${event.description}`)
    && event.startDate <= monthEnd
    && event.endDate >= monthStart
  ))

  return (
    <section className="calendar-surface card" aria-label="Kalendarz miesięczny">
      <div className="month-toolbar d-flex align-items-center justify-content-between gap-2 p-2">
        <MonthNavigation
          className="month-navigation--calendar"
          currentMonth={currentMonth}
          transitionDirection={monthTransitionDirection}
          onMonthChange={onMonthChange}
        />
        <button className="btn btn-outline-secondary today-button" type="button" onClick={() => onDateSelect(today)}>
          Dzisiaj
        </button>
      </div>

      <div
        className={`calendar-grid${monthTransitionDirection ? ` month-transition__content--${monthTransitionDirection}` : ''}`}
        key={`${currentMonth.getFullYear()}-${currentMonth.getMonth()}`}
        role="grid"
        aria-label={formatMonth(currentMonth)}
        style={{ '--calendar-week-count': days.length / 7 }}
      >
        {weekdays.map((day) => (
          <div className="calendar-grid__weekday" role="columnheader" key={day}>
            {day}
          </div>
        ))}
        {days.map((date) => {
          const dateKey = toDateKey(date)
          const dayEvents = events.filter(
            (event) => event.startDate <= dateKey && event.endDate >= dateKey,
          )
          const selected = dateKey === selectedDate
          const isToday = dateKey === today
          const isInSchoolYear = dateKey >= schoolYear.start_date && dateKey <= schoolYear.end_date
          const holiday = isInSchoolYear ? holidaysByDate.get(dateKey) : null
          const practicePeriod = isInSchoolYear && !isWeekend(date)
            ? practicePeriods.find((period) => dateKey >= period.startDate && dateKey <= period.endDate)
            : null

          return (
            <div
              className={[
                'calendar-day',
                date.getMonth() !== currentMonth.getMonth() && 'calendar-day--outside',
                holiday && 'calendar-day--holiday',
                selected && 'calendar-day--selected',
                isToday && 'calendar-day--today',
              ]
                .filter(Boolean)
                .join(' ')}
              role="gridcell"
              key={dateKey}
            >
              <button
                className="calendar-day__number"
                type="button"
                aria-label={`${date.getDate()} ${formatMonth(date)}${holiday ? `, ${holiday.title}, dzień ustawowo wolny` : ''}${practicePeriod ? `, praktyki zawodowe, klasy ${practicePeriod.classes.join(', ')}` : ''}${dayEvents.length ? `, ${dayEvents.length} wydarzeń` : ''}`}
                aria-pressed={selected}
                title={[holiday?.title, practicePeriod && `Praktyki zawodowe: ${practicePeriod.classes.join(', ')}`].filter(Boolean).join(' · ') || undefined}
                onClick={() => onDateSelect(dateKey)}
              >
                {date.getDate()}
              </button>
              <div className="calendar-day__events">
                {dayEvents.slice(0, 1).map((event) => (
                  <button
                    className="event-chip event-colorized"
                    key={event.id}
                    type="button"
                    title={`${event.startTime} ${event.title}`}
                    style={{ '--event-hue': eventColorHues.get(event.id) }}
                    onClick={() => onEventSelect(event, dateKey)}
                  >
                    <span className="event-chip__time">{event.allDay ? 'Cały dzień' : event.startTime}</span>
                    <span className="event-chip__title">{event.title}</span>
                  </button>
                ))}
                <div className="calendar-day__dots" aria-hidden="true">
                  {dayEvents.slice(0, 4).map((event) => (
                    <span
                      className={[
                        'category-dot',
                        'event-color-dot',
                        'calendar-day__dot',
                        dayEvents[0]?.id === event.id && 'calendar-day__dot--first',
                      ]
                        .filter(Boolean)
                        .join(' ')}
                      style={{ '--event-hue': eventColorHues.get(event.id) }}
                      key={event.id}
                    />
                  ))}
                </div>
              </div>
            </div>
          )
        })}
      </div>
      {(monthPracticePeriods.length > 0 || monthHolidays.length > 0 || monthDaysOff.length > 0) && (
        <div className="calendar-grid__legend" aria-label="Legenda kalendarza">
          {monthPracticePeriods.length > 0 && (
            <div className="calendar-grid__legend-group">
              <strong className="calendar-grid__legend-label">Praktyki zawodowe:</strong>
              <div className="calendar-grid__legend-entries">
                {monthPracticePeriods.map((period) => (
                  <span className="calendar-grid__legend-entry" key={period.id}>
                    {formatDateRange(period.startDate, period.endDate)} — klasy {period.classes.join(', ')}
                  </span>
                ))}
              </div>
            </div>
          )}
          {monthHolidays.length > 0 && (
            <div className="calendar-grid__legend-group">
              <strong className="calendar-grid__legend-label">Święta ustawowe (czerwone obramowanie):</strong>
              <div className="calendar-grid__legend-entries">
                {monthHolidays.map((holiday) => (
                  <span className="calendar-grid__legend-entry" key={holiday.dateKey}>
                    {formatDateRange(holiday.dateKey, holiday.dateKey)} — {holiday.title}
                  </span>
                ))}
              </div>
            </div>
          )}
          {monthDaysOff.length > 0 && (
            <div className="calendar-grid__legend-group">
              <strong className="calendar-grid__legend-label">Dni wolne od zajęć:</strong>
              <div className="calendar-grid__legend-entries">
                {monthDaysOff.map((event) => (
                  <span className="calendar-grid__legend-entry" key={event.id}>
                    {formatDateRange(event.startDate, event.endDate)} — {event.title}
                  </span>
                ))}
              </div>
            </div>
          )}
        </div>
      )}
    </section>
  )
}

export default CalendarGrid
