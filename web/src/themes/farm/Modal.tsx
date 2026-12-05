import { AnimatePresence, motion } from 'framer-motion'
import type { ReactNode } from 'react'

interface ModalProps {
  open: boolean
  title?: string
  size?: 'xs' | 'sm' | 'md' | 'lg' | 'xl'
  centered?: boolean
  children?: ReactNode
}

/** wooden frame around a paper window, 50 % flat overlay (no backdrop-filter: CEF paints it black) */
export default function Modal({ open, title, size, centered, children }: ModalProps) {
  return (
    <AnimatePresence>
      {open && (
        <motion.div
          key="overlay"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.15 }}
          className={`rec-interactive farm-overlay ${centered === true ? 'farm-overlay--centered' : ''}`}
        >
          <div className={`farm-modal farm-modal--${size ?? 'md'}`} role="dialog" aria-modal="true">
            {title !== undefined && title !== '' && (
              <div className="farm-modal__header">
                <p className="farm-modal__title">{title}</p>
              </div>
            )}
            <div className="farm-modal__body">{children}</div>
          </div>
        </motion.div>
      )}
    </AnimatePresence>
  )
}
