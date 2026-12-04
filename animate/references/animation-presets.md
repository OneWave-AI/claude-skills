# Animation Presets Library

Complete reference for all animation presets available in the video template system. These are defined in `lib/video/animations.ts`.

## Spring Presets

Use springs for natural, physical motion. Import from `@/lib/video/animations`.

```typescript
export const springs = {
  snappy: { type: 'spring', stiffness: 400, damping: 30 },   // Quick, decisive
  bouncy: { type: 'spring', stiffness: 300, damping: 15 },   // Playful, energetic
  gentle: { type: 'spring', stiffness: 100, damping: 20 },   // Soft, calm
  stiff: { type: 'spring', stiffness: 600, damping: 40 },    // Rigid, mechanical
  wobbly: { type: 'spring', stiffness: 200, damping: 10 },   // Jelly-like
  smooth: { type: 'spring', stiffness: 120, damping: 25 },   // Balanced
  poppy: { type: 'spring', stiffness: 500, damping: 22 },    // Snappy pop
};
```

## Easing Presets

Use easings for precise, controlled motion.

```typescript
export const easings = {
  easeOut: { ease: [0.16, 1, 0.3, 1] },     // Decelerate smoothly
  circOut: { ease: 'circOut' },               // Circular deceleration
  easeInOut: { ease: [0.4, 0, 0.2, 1] },     // Symmetric
  backOut: { ease: 'backOut' },               // Slight overshoot
  expoOut: { ease: [0.16, 1, 0.3, 1] },      // Exponential deceleration
};
```

## Scene Transitions

Apply to the root `motion.div` of each scene via spread: `{...sceneTransitions.fadeBlur}`

### fadeBlur
Fade in/out with blur. Best for: intros, outros, dreamy scenes.
```typescript
initial: { opacity: 0, filter: 'blur(20px)' }
animate: { opacity: 1, filter: 'blur(0px)' }
exit: { opacity: 0, filter: 'blur(20px)' }
duration: 0.8, ease: 'circOut'
```

### scaleFade
Scale up with fade. Best for: product reveals, confident entrances.
```typescript
initial: { opacity: 0, scale: 0.95 }
animate: { opacity: 1, scale: 1 }
exit: { opacity: 0, scale: 1.05, filter: 'blur(10px)' }
duration: 0.8, ease: 'circOut'
```

### slideLeft / slideRight
Horizontal slide. Best for: sequential flow, timeline progression.
```typescript
// slideLeft
initial: { opacity: 0, x: 100 }
animate: { opacity: 1, x: 0 }
exit: { opacity: 0, x: -100 }

// slideRight
initial: { opacity: 0, x: -100 }
animate: { opacity: 1, x: 0 }
exit: { opacity: 0, x: 100 }
duration: 0.6, ease: 'circOut'
```

### slideUp
Vertical slide upward. Best for: content reveals, list items.
```typescript
initial: { opacity: 0, y: 50 }
animate: { opacity: 1, y: 0 }
exit: { opacity: 0, y: -50 }
duration: 0.6, ease: 'circOut'
```

### wipe
Clip-path wipe from left. Best for: clean, directional transitions.
```typescript
initial: { clipPath: 'inset(0 100% 0 0)' }
animate: { clipPath: 'inset(0 0% 0 0)' }
exit: { clipPath: 'inset(0 0 0 100%)' }
duration: 0.8
```

### zoomThrough
Zoom from small to full to oversized. Best for: immersive, forward momentum.
```typescript
initial: { opacity: 0, scale: 0.5 }
animate: { opacity: 1, scale: 1 }
exit: { opacity: 0, scale: 1.5 }
duration: 1, ease: 'circOut'
```

### crossDissolve
Simple fade. Best for: gentle, emotional transitions.
```typescript
initial: { opacity: 0 }
animate: { opacity: 1 }
exit: { opacity: 0 }
duration: 0.6
```

### clipCircle
Circular reveal from center. Best for: spotlight, focus attention.
```typescript
initial: { clipPath: 'circle(0% at 50% 50%)' }
animate: { clipPath: 'circle(100% at 50% 50%)' }
exit: { clipPath: 'circle(0% at 50% 50%)' }
duration: 1
```

### clipPolygon
Polygon reveal expanding from center. Best for: dramatic reveals.
```typescript
initial: { clipPath: 'polygon(50% 0%, 50% 0%, 50% 100%, 50% 100%)' }
animate: { clipPath: 'polygon(0% 0%, 100% 0%, 100% 100%, 0% 100%)' }
exit: { clipPath: 'polygon(50% 0%, 50% 0%, 50% 100%, 50% 100%)' }
duration: 0.8
```

### perspectiveFlip
3D Y-axis flip. Best for: card reveals, perspective changes.
```typescript
initial: { opacity: 0, rotateY: -90, transformPerspective: 1200 }
animate: { opacity: 1, rotateY: 0, transformPerspective: 1200 }
exit: { opacity: 0, rotateY: 90, transformPerspective: 1200 }
duration: 0.8
```

### morphExpand
Expand from circle to full screen. Best for: grand finales, CTAs.
```typescript
initial: { opacity: 0, scale: 0.3, borderRadius: '50%' }
animate: { opacity: 1, scale: 1, borderRadius: '0%' }
exit: { opacity: 0, scale: 2.5, filter: 'blur(30px)' }
duration: 1
```

### splitHorizontal / splitVertical
Reveal from center outward. Best for: dramatic reveals, before/after.
```typescript
// splitHorizontal
initial: { clipPath: 'inset(50% 0 50% 0)' }
animate: { clipPath: 'inset(0% 0 0% 0)' }

// splitVertical
initial: { clipPath: 'inset(0 50% 0 50%)' }
animate: { clipPath: 'inset(0 0% 0 0%)' }
duration: 0.8
```

### pushLeft / pushRight
Full-width push. Best for: slide deck feel.
```typescript
// pushLeft
initial: { x: '100%' }
animate: { x: 0 }
exit: { x: '-100%' }
duration: 0.7
```

## Element Animations

Apply to individual elements within a scene.

```typescript
popIn:              { scale: 0 -> 1, spring }          // Bouncy entrance
fadeUp:             { opacity: 0, y: 20 -> visible }   // Subtle reveal
fadeDown:           { opacity: 0, y: -20 -> visible }  // Top-down reveal
slideInLeft:        { opacity: 0, x: -30 -> visible }  // From left
slideInRight:       { opacity: 0, x: 30 -> visible }   // From right
blurIn:             { blur: 20px -> 0, fade in }       // Soft focus
elasticScale:       { scale: 0 -> 1, elastic spring }  // Playful
perspectiveRotateIn: { rotateX: -60 -> 0, 3D }        // Card flip in
pulse:              { scale: 1 -> 1.05 -> 1, loop }   // Attention
float:              { y: 0 -> -10 -> 0, loop }        // Hovering
```

## Kinetic Typography

For character-by-character text reveals:

```typescript
// Wrap each character in motion.span
charVariants = {
  hidden: { opacity: 0, y: 40, rotateX: -40 },
  visible: { opacity: 1, y: 0, rotateX: 0, spring }
};

charContainerVariants = {
  hidden: {},
  visible: { staggerChildren: 0.03, delayChildren: 0.1 }
};
```

## Stagger Configs

For animating lists and grids:

```typescript
staggerConfigs = {
  fast:       { staggerChildren: 0.05, delayChildren: 0 },
  medium:     { staggerChildren: 0.1, delayChildren: 0.1 },
  slow:       { staggerChildren: 0.2, delayChildren: 0.2 },
  reverse:    { staggerChildren: 0.1, staggerDirection: -1 },
  charFast:   { staggerChildren: 0.02, delayChildren: 0 },
  charMedium: { staggerChildren: 0.04, delayChildren: 0.1 },
};
```

## Utility Functions

```typescript
staggerDelay(index, baseDelay = 0.1)  // Calculate delay for index
customSpring(stiffness, damping)       // Create custom spring
withDelay(transition, delay)           // Add delay to any transition
```
