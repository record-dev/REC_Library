import { AnimatePresence, motion } from 'framer-motion'
import { useProgress } from '../../features/useProgress'
import { t } from '../../i18n'

/** a gold fill in a dark groove cut into a wooden plate; the label sits above the groove so it never lands on the gold */
export default function ProgressBar() {
  const { data, value } = useProgress()
  const middle = data?.position === 'middle'

  return (
    <AnimatePresence>
      {data !== null && data.circle === true && (
        <div key="circle-wrap" className={`farm-circle-wrap ${middle ? '' : 'farm-circle-wrap--bottom'}`}>
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className={`farm-circle ${middle ? 'farm-circle--middle' : ''}`}
          >
            <div className="farm-circle__ring">
              <svg viewBox="0 0 90 90" width="90" height="90">
                <circle className="farm-circle__track" cx="45" cy="45" r="39" />
                <circle className="farm-circle__bar" cx="45" cy="45" r="39" style={{ animationDuration: `${data.duration}ms` }} />
              </svg>
              <p className="farm-circle__value farm-num">{t('PERCENT', { value })}</p>
            </div>
            {data.label !== undefined && <p className="farm-circle__label">{data.label}</p>}
          </motion.div>
        </div>
      )}

      {data !== null && data.circle !== true && (
        <div key="bar-wrap" className="farm-progress-wrap">
          <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }} className="farm-progress">
            {data.label !== undefined && <p className="farm-progress__label">{data.label}</p>}
            <div className="farm-progress__track">
              <div className="farm-progress__bar" style={{ animationDuration: `${data.duration}ms` }} />
            </div>
          </motion.div>
        </div>
      )}
    </AnimatePresence>
  )
}
