import { AnimatePresence, motion, useReducedMotion } from 'framer-motion'
import { useVideoPlayer } from '@/lib/video'

const scenes = [
  { step: '01 / Intake', title: 'Client brief received', detail: 'A new website for a neighborhood bakery.' },
  { step: '02 / Draft', title: 'Scope drafted', detail: 'Brand direction, five pages and a launch checklist.' },
  { step: '03 / Review', title: 'Ready for approval', detail: 'The account lead checks scope, pricing and dates.' },
]
const durations = { intake: 5000, draft: 5000, review: 5000 }

export default function VideoTemplate() {
  const { currentScene } = useVideoPlayer({ durations })
  const scene = scenes[currentScene]
  const reduceMotion = useReducedMotion()
  return (
    <main className="example-stage">
      <AnimatePresence mode="wait">
        <motion.article key={scene.step}
          initial={{ opacity: 0, y: reduceMotion ? 0 : 12 }}
          animate={{ opacity: 1, y: 0 }} exit={{ opacity: 0 }}
          transition={{ duration: reduceMotion ? 0 : 0.3 }}>
          <p className="example-step">{scene.step}</p>
          <h1>{scene.title}</h1>
          <p className="example-detail">{scene.detail}</p>
          <div className="example-progress" aria-hidden="true">
            {scenes.map((item, index) => <span key={item.step} className={index <= currentScene ? 'active' : ''} />)}
          </div>
        </motion.article>
      </AnimatePresence>
    </main>
  )
}
