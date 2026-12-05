import { useEffect, useState } from 'react'
import DevPanel from './components/DevPanel'
import Menu from './components/Menu'
import { currentLocale, setStrings, type Strings } from './i18n'
import { copyText, fetchNui, inFiveM, useNuiEvent } from './nui'
import { applyTheme, initialTheme, normalizeTheme, themeRootClass, type ThemeName, type ThemeState } from './theme'
import { THEMES } from './themes'

const mockEnabled = import.meta.env.DEV && inFiveM === false && new URLSearchParams(location.search).get('mock') === '1'

/** Tells Lua this tree is attached, so anything it queued during a remount can be sent again. Last child on purpose: effects run in order. */
function MountedSignal({ theme, seq }: { theme: ThemeName; seq: number | undefined }) {
  useEffect(() => {
    if (inFiveM === false) return
    fetchNui('mounted', { theme, locale: currentLocale(), seq }).catch(() => undefined)
  }, [])

  return null
}

export default function App() {
  // bumped when the strings change so every t() call re-renders
  const [localeVersion, setLocaleVersion] = useState(0)
  const [theme, setTheme] = useState<ThemeState>(initialTheme)
  // sequence of the last setTheme / setLocale, sent back so Lua can tell a stale mounted
  const [seq, setSeq] = useState<number | undefined>(undefined)

  useEffect(() => {
    void fetchNui('ready')
  }, [])

  useEffect(() => {
    applyTheme(theme)
  }, [theme])

  useNuiEvent<Strings>('setLocale', (strings, nextSeq) => {
    setStrings(strings)
    if (nextSeq !== undefined) setSeq(nextSeq)
    setLocaleVersion((v) => v + 1)
  })

  useNuiEvent<unknown>('setTheme', (next, nextSeq) => {
    setTheme(normalizeTheme(next))
    if (nextSeq !== undefined) setSeq(nextSeq)
  })

  useNuiEvent<{ text: string }>('clipboard', (data) => {
    copyText(data.text)
  })

  const Skin = THEMES[theme.name]

  return (
    <>
      <Menu />
      <div key={`${theme.name}-${localeVersion}`} className={`dark text-foreground ${themeRootClass(theme.name)}`}>
        <Skin.TextUI />
        <Skin.HelpText />
        <Skin.Subtitle />
        <Skin.Gauge />
        <Skin.ProgressBar />
        <Skin.ContextMenu />
        <Skin.AlertDialog />
        <Skin.InputDialog />
        {mockEnabled && <DevPanel />}
        <MountedSignal theme={theme.name} seq={seq} />
      </div>
    </>
  )
}
