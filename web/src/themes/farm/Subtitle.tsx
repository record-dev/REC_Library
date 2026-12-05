import { AnimatePresence, motion } from 'framer-motion'
import { RichText } from '../../components/RichText'
import { useSubtitle } from '../../features/useSubtitle'

/** the objective text at the bottom of the screen, wooden plate, or bare text when the background is off */
export default function Subtitle() {
  const { entry, config } = useSubtitle()
  const data = entry?.data ?? null

  return (
    <div className="farm-subtitle-wrap" style={{ bottom: config.offsetY }}>
      <AnimatePresence mode="wait">
        {entry !== null && data !== null && (
          <motion.div
            key={entry.seq}
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: 10 }}
            transition={{ duration: config.animationDuration / 1000 }}
            className={`farm-subtitle ${config.background === true ? '' : 'farm-subtitle--plain'}`}
            style={{ maxWidth: config.maxWidth, fontSize: `${17 * config.fontScale}px` }}
          >
            {data.name !== undefined && data.name !== '' && (
              <span className="farm-subtitle__name" style={{ color: data.color }}>
                {data.name}
              </span>
            )}
            <span className="farm-subtitle__text">
              <RichText text={data.text} keyColor={data.color} keyClassName="farm-key" />
            </span>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  )
}
