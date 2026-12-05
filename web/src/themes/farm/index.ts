import type { ThemeComponents } from '../types'
import AlertDialog from './AlertDialog'
import ContextMenu from './ContextMenu'
import Gauge from './Gauge'
import HelpText from './HelpText'
import InputDialog from './InputDialog'
import ProgressBar from './ProgressBar'
import Subtitle from './Subtitle'
import TextUI from './TextUI'
import './fonts/fonts.css'
import './farm.css'

/** a ranch notice board: dark wooden plates for the HUD, paper windows in a wooden frame for the dialogs */
const farm: ThemeComponents = { TextUI, HelpText, Subtitle, Gauge, ProgressBar, ContextMenu, AlertDialog, InputDialog }

export default farm
