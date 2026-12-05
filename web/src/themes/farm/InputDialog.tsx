import { useEffect, useRef, useState, type ReactNode } from 'react'
import ColorPicker from '../../components/ColorPicker'
import { useInput, type InputValue } from '../../features/useInput'
import { t } from '../../i18n'
import { iconClass } from '../../nui'
import type { InputRow } from '../../types'
import Modal from './Modal'

export default function InputDialog() {
  const { data, values, allowCancel, complete, close, setValue } = useInput()

  return (
    <Modal open={data !== null} size="xs" centered title={data?.heading}>
      {data !== null && (
        <form
          className="farm-modal__body"
          onSubmit={(event) => {
            event.preventDefault()
            if (complete) close(true)
          }}
        >
          {data.rows.map((row, index) => (
            <Row key={index} row={row} value={values[index]} onChange={(value) => setValue(index, value)} />
          ))}
          <div className="farm-modal__actions">
            <button type="button" className="farm-btn farm-btn--cancel" disabled={allowCancel === false} onClick={() => close(false)}>
              {t('CANCEL')}
            </button>
            <button type="submit" className="farm-btn farm-btn--confirm" disabled={complete === false}>
              {t('CONFIRM')}
            </button>
          </div>
        </form>
      )}
    </Modal>
  )
}

interface FieldProps {
  row: InputRow
  children: ReactNode
  /** something on the right of the label, the slider value */
  aside?: ReactNode
}

function Field({ row, children, aside }: FieldProps) {
  const icon = iconClass(row.icon)

  return (
    <div className="farm-field">
      <label className={`farm-field__label ${aside !== undefined ? 'farm-field__label--row' : ''}`}>
        {row.label}
        {row.required === true && <span className="farm-field__required" title={t('REQUIRED')}>{t('REQUIRED_MARK')}</span>}
        {aside}
      </label>
      {row.description !== undefined && <p className="farm-field__description">{row.description}</p>}
      <div className="farm-field__control">
        {icon !== undefined && (
          <div className="farm-field__icon">
            <i className={`${icon} fa-fw`} />
          </div>
        )}
        {children}
      </div>
    </div>
  )
}

interface RowProps {
  row: InputRow
  value: InputValue
  onChange: (value: InputValue) => void
}

function Row({ row, value, onChange }: RowProps) {
  const hasIcon = iconClass(row.icon) !== undefined
  const inputClass = `farm-input ${hasIcon ? 'farm-input--icon' : ''}`

  switch (row.type) {
    case 'number':
      return (
        <Field row={row}>
          <input
            type="number"
            className={inputClass}
            placeholder={row.placeholder}
            min={row.min}
            max={row.max}
            step={row.step}
            disabled={row.disabled === true}
            value={value === null ? '' : String(value)}
            onChange={(event) => onChange(event.target.value)}
          />
        </Field>
      )

    case 'checkbox':
      return (
        <label className={`farm-checkbox ${row.disabled === true ? 'farm-checkbox--disabled' : ''}`}>
          <input type="checkbox" checked={value === true} disabled={row.disabled === true} onChange={(event) => onChange(event.target.checked)} />
          <span className="farm-checkbox__box">
            <i className="fa-solid fa-check" />
          </span>
          <span>
            <span className="farm-checkbox__label">
              {row.label}
              {row.required === true && <span className="farm-field__required" title={t('REQUIRED')}>{t('REQUIRED_MARK')}</span>}
            </span>
            {row.description !== undefined && <p className="farm-checkbox__description">{row.description}</p>}
          </span>
        </label>
      )

    case 'select':
    case 'multi-select':
      return (
        <Field row={row}>
          <SelectControl row={row} value={value} onChange={onChange} hasIcon={hasIcon} />
        </Field>
      )

    case 'slider': {
      const min = row.min ?? 0
      const max = row.max ?? 100
      const current = typeof value === 'number' ? value : min
      const fill = max > min ? ((current - min) / (max - min)) * 100 : 0

      return (
        <Field row={row} aside={<span className="farm-slider-value farm-num">{current}</span>}>
          <input
            type="range"
            className="farm-slider"
            style={{ '--fm-slider-fill': `${fill}%` } as React.CSSProperties}
            min={min}
            max={max}
            step={row.step ?? 1}
            value={current}
            disabled={row.disabled === true}
            onChange={(event) => onChange(Number(event.target.value))}
          />
        </Field>
      )
    }

    case 'color':
      return (
        <Field row={{ ...row, icon: undefined }}>
          <ColorPicker
            value={typeof value === 'string' ? value : '#000000'}
            placeholder={row.placeholder}
            disabled={row.disabled === true}
            onChange={(hex) => onChange(hex)}
            classNames={{ hex: 'farm-input' }}
          />
        </Field>
      )

    case 'date':
    case 'time':
      return (
        <Field row={row}>
          <input
            type={row.type}
            className={inputClass}
            disabled={row.disabled === true}
            value={typeof value === 'string' ? value : ''}
            onChange={(event) => onChange(event.target.value)}
          />
        </Field>
      )

    case 'textarea':
      return (
        <Field row={row}>
          <AutoTextarea row={row} value={typeof value === 'string' ? value : ''} onChange={onChange} className={inputClass} />
        </Field>
      )

    default:
      return (
        <Field row={row}>
          <input
            type={row.password === true ? 'password' : 'text'}
            className={inputClass}
            placeholder={row.placeholder}
            minLength={row.min}
            maxLength={row.max}
            disabled={row.disabled === true}
            value={typeof value === 'string' ? value : ''}
            onChange={(event) => onChange(event.target.value)}
          />
        </Field>
      )
  }
}

interface AutoTextareaProps {
  row: InputRow
  value: string
  className: string
  onChange: (value: InputValue) => void
}

function AutoTextarea({ row, value, className, onChange }: AutoTextareaProps) {
  const ref = useRef<HTMLTextAreaElement>(null)

  useEffect(() => {
    if (row.autosize !== true || ref.current === null) return
    ref.current.style.height = 'auto'
    ref.current.style.height = `${ref.current.scrollHeight + 2}px`
  }, [value, row.autosize])

  return (
    <textarea
      ref={ref}
      className={className}
      rows={row.autosize === true ? 1 : 3}
      placeholder={row.placeholder}
      minLength={row.min}
      maxLength={row.max}
      disabled={row.disabled === true}
      value={value}
      onChange={(event) => onChange(event.target.value)}
    />
  )
}

interface SelectControlProps {
  row: InputRow
  value: InputValue
  hasIcon: boolean
  onChange: (value: InputValue) => void
}

function SelectControl({ row, value, hasIcon, onChange }: SelectControlProps) {
  const [open, setOpen] = useState(false)
  const [query, setQuery] = useState('')
  const wrapper = useRef<HTMLDivElement>(null)
  const multiple = row.type === 'multi-select'
  const options = Array.isArray(row.options) ? row.options : []
  const selected = multiple ? (Array.isArray(value) ? value : []) : typeof value === 'string' ? [value] : []
  const labelOf = (key: string) => options.find((option) => option.value === key)?.label ?? key
  const shown = row.searchable === true && query !== '' ? options.filter((option) => (option.label ?? option.value).toLowerCase().includes(query.toLowerCase())) : options

  useEffect(() => {
    if (open === false) return

    const onDown = (event: MouseEvent) => {
      if (wrapper.current !== null && wrapper.current.contains(event.target as Node) === false) setOpen(false)
    }

    window.addEventListener('mousedown', onDown)
    return () => window.removeEventListener('mousedown', onDown)
  }, [open])

  const toggle = (key: string) => {
    if (multiple) {
      onChange(selected.includes(key) ? selected.filter((item) => item !== key) : [...selected, key])
      return
    }
    onChange(row.clearable === true && selected[0] === key ? null : key)
    setOpen(false)
  }

  return (
    <div
      ref={wrapper}
      onKeyDown={(event) => {
        if (event.key === 'Escape' && open) {
          event.stopPropagation()
          setOpen(false)
        }
      }}
    >
      <button
        type="button"
        className={`farm-input farm-input--select ${multiple ? 'farm-input--multi' : ''} ${hasIcon ? 'farm-input--icon' : ''} ${open ? 'farm-input--open' : ''}`}
        disabled={row.disabled === true}
        onClick={() => setOpen((state) => !state)}
      >
        {selected.length === 0 ? (
          <span className="farm-input__placeholder">{row.placeholder ?? t('SELECT_PLACEHOLDER')}</span>
        ) : multiple ? (
          <span className="farm-input__chips">
            {selected.map((key) => (
              <span key={key} className="farm-chip">
                <span>{labelOf(key)}</span>
                <span
                  role="button"
                  className="farm-chip__remove"
                  aria-label={t('CLOSE')}
                  onClick={(event) => {
                    event.stopPropagation()
                    toggle(key)
                  }}
                >
                  <i className="fa-solid fa-xmark" />
                </span>
              </span>
            ))}
          </span>
        ) : (
          <span className="farm-input__value">{labelOf(selected[0])}</span>
        )}
        <i className="fa-solid fa-chevron-down farm-input__chevron" />
      </button>

      {open && (
        <div className="farm-dropdown">
          {row.searchable === true && (
            <input
              type="text"
              className="farm-input"
              style={{ marginBottom: 4 }}
              autoFocus
              placeholder={t('SEARCH_PLACEHOLDER')}
              value={query}
              onChange={(event) => setQuery(event.target.value)}
            />
          )}
          {shown.length === 0 && <p className="farm-dropdown__empty">{t('SELECT_EMPTY')}</p>}
          {shown.map((option) => {
            const active = selected.includes(option.value)
            return (
              <button
                key={option.value}
                type="button"
                className={`farm-dropdown__item ${active ? 'farm-dropdown__item--selected' : ''}`}
                onClick={() => toggle(option.value)}
              >
                <span>{option.label ?? option.value}</span>
                {multiple && active && <i className="fa-solid fa-check" />}
              </button>
            )
          })}
        </div>
      )}
    </div>
  )
}
