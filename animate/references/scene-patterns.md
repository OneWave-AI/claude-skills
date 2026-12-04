# Scene Patterns Reference

Common scene layouts and code patterns for building animated videos. Each pattern is a complete React component.

## Pattern 1: Hero / Brand Intro

Full-screen centered brand reveal with background image and gradient overlay.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';

export function SceneHero() {
  return (
    <motion.div
      className="absolute inset-0 flex flex-col items-center justify-center w-full h-full"
      {...sceneTransitions.fadeBlur}
    >
      {/* Animated background */}
      <motion.div
        className="absolute inset-0 z-0 bg-cover bg-center"
        style={{ backgroundImage: `url(${bgImage})` }}
        initial={{ scale: 1.1, opacity: 0 }}
        animate={{ scale: 1, opacity: 0.6 }}
        transition={{ duration: 4, ease: "easeOut" }}
      />
      <div className="absolute inset-0 bg-gradient-to-t from-[var(--color-bg-dark)] via-transparent to-[var(--color-bg-dark)] opacity-80" />

      {/* Content */}
      <motion.div
        className="z-10 text-center flex flex-col items-center"
        variants={containerVariants}
        initial="hidden"
        animate="visible"
      >
        <motion.div variants={itemVariants} className="mb-[2vw]">
          <img src={logo} alt="Logo" className="h-[12vw] object-contain drop-shadow-2xl" />
        </motion.div>
        <motion.h1 variants={itemVariants} className="text-[6vw] font-bold tracking-tight text-gradient font-display mb-[1.5vw]">
          Brand Name
        </motion.h1>
        <motion.p variants={itemVariants} className="text-[2.5vw] text-[var(--color-text-secondary)] font-body max-w-[50vw]">
          Tagline goes here
        </motion.p>
      </motion.div>
    </motion.div>
  );
}
```

## Pattern 2: Problem / Pain Points Grid

3-column grid showing problems with icons.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';
import { Target, Zap, ShieldAlert } from 'lucide-react';

export function SceneProblem() {
  return (
    <motion.div
      className="absolute inset-0 flex flex-col items-center justify-center w-full h-full bg-[var(--color-bg-dark)]"
      {...sceneTransitions.slideLeft}
    >
      {/* Animated glow blob */}
      <div className="absolute inset-0 overflow-hidden pointer-events-none">
        <motion.div
          className="absolute -top-[20%] -left-[10%] w-[60%] h-[60%] rounded-full bg-[var(--color-accent)]/10 blur-[120px]"
          animate={{ scale: [1, 1.2, 1], opacity: [0.3, 0.5, 0.3] }}
          transition={{ duration: 4, repeat: Infinity, ease: "easeInOut" }}
        />
      </div>

      <motion.div className="z-10 w-full max-w-[80vw]" variants={containerVariants} initial="hidden" animate="visible">
        <motion.h2 variants={itemVariants} className="text-[4vw] font-bold font-display mb-[4vw] text-center">
          The Problem
        </motion.h2>
        <div className="grid grid-cols-3 gap-[2vw]">
          {[
            { icon: Target, title: "Pain Point 1", desc: "Description here." },
            { icon: Zap, title: "Pain Point 2", desc: "Description here." },
            { icon: ShieldAlert, title: "Pain Point 3", desc: "Description here." }
          ].map((item, index) => (
            <motion.div
              key={index}
              variants={itemVariants}
              className="glass-panel p-[2vw] rounded-[1vw] flex flex-col items-center text-center"
              transition={{ delay: index * 0.2 }}
            >
              <div className="w-[4vw] h-[4vw] rounded-full bg-[var(--color-bg-muted)] flex items-center justify-center mb-[1.5vw] border border-white/5">
                <item.icon className="w-[2vw] h-[2vw] text-[var(--color-accent)]" />
              </div>
              <h3 className="text-[2vw] font-bold mb-[1vw]">{item.title}</h3>
              <p className="text-[var(--color-text-secondary)] text-[1.2vw]">{item.desc}</p>
            </motion.div>
          ))}
        </div>
      </motion.div>
    </motion.div>
  );
}
```

## Pattern 3: Solution / Features with Image

Split layout: image left, features list right.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';
import { CheckCircle2 } from 'lucide-react';

export function SceneSolution() {
  return (
    <motion.div
      className="absolute inset-0 flex items-center justify-center w-full h-full bg-[var(--color-bg-dark)]"
      {...sceneTransitions.scaleFade}
    >
      <div className="w-full max-w-[80vw] grid grid-cols-2 gap-[4vw] items-center">
        {/* Floating image */}
        <motion.div
          initial={{ opacity: 0, x: -50 }}
          animate={{ opacity: 1, x: 0 }}
          transition={{ duration: 0.8, ease: "easeOut" }}
          className="relative flex justify-center"
        >
          <div className="absolute inset-0 bg-[var(--color-accent)]/20 blur-[80px] rounded-full" />
          <motion.img
            src={productImage}
            alt="Product"
            className="w-[30vw] object-contain relative z-10"
            animate={{ y: [0, -15, 0] }}
            transition={{ duration: 4, repeat: Infinity, ease: "easeInOut" }}
          />
        </motion.div>

        {/* Feature list */}
        <motion.div variants={containerVariants} initial="hidden" animate="visible" className="flex flex-col gap-[1.5vw]">
          <motion.h2 variants={itemVariants} className="text-[4vw] font-bold font-display leading-tight">
            Our Solution
          </motion.h2>
          <motion.p variants={itemVariants} className="text-[1.5vw] text-[var(--color-text-secondary)] mb-[1vw]">
            Brief description of the solution.
          </motion.p>
          <div className="flex flex-col gap-[1vw]">
            {["Feature One", "Feature Two", "Feature Three"].map((feature, i) => (
              <motion.div key={i} variants={itemVariants} className="flex items-center gap-[1vw]">
                <CheckCircle2 className="text-[var(--color-success)] w-[1.5vw] h-[1.5vw] shrink-0" />
                <span className="text-[1.5vw]">{feature}</span>
              </motion.div>
            ))}
          </div>
        </motion.div>
      </div>
    </motion.div>
  );
}
```

## Pattern 4: Stats / Metrics Cards

Staggered cards sliding in from the right.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';

export function SceneStats() {
  return (
    <motion.div
      className="absolute inset-0 flex items-center justify-center w-full h-full bg-[var(--color-bg-dark)]"
      {...sceneTransitions.splitHorizontal}
    >
      <motion.div className="z-10 w-full max-w-[80vw]" variants={containerVariants} initial="hidden" animate="visible">
        <motion.h2 variants={itemVariants} className="text-[4vw] font-bold font-display mb-[3vw] text-center">
          By the Numbers
        </motion.h2>
        <div className="grid grid-cols-3 gap-[2vw]">
          {[
            { value: "10x", label: "Faster Deployment" },
            { value: "99.9%", label: "Uptime" },
            { value: "500+", label: "Enterprise Clients" }
          ].map((stat, i) => (
            <motion.div
              key={i}
              initial={{ opacity: 0, x: 50 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.6, delay: i * 0.2, ease: "circOut" }}
              className="glass-panel p-[2vw] rounded-[1vw] text-center border border-white/5"
            >
              <div className="text-[4vw] font-bold text-gradient-accent mb-[0.5vw]">{stat.value}</div>
              <div className="text-[1.2vw] text-[var(--color-text-secondary)]">{stat.label}</div>
            </motion.div>
          ))}
        </div>
      </motion.div>
    </motion.div>
  );
}
```

## Pattern 5: CTA / Outro

Centered call-to-action with expanding glow background.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';

export function SceneOutro() {
  return (
    <motion.div
      className="absolute inset-0 flex flex-col items-center justify-center w-full h-full bg-[var(--color-bg-dark)]"
      {...sceneTransitions.morphExpand}
    >
      {/* Expanding glow */}
      <div className="absolute inset-0 pointer-events-none">
        <motion.div
          className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[80vw] h-[80vw] rounded-full bg-[var(--color-accent)]/10 blur-[150px]"
          initial={{ scale: 0 }}
          animate={{ scale: 1 }}
          transition={{ duration: 3, ease: "easeOut" }}
        />
      </div>

      <motion.div className="z-10 text-center flex flex-col items-center max-w-[60vw]" variants={containerVariants} initial="hidden" animate="visible">
        <motion.h2 variants={itemVariants} className="text-[5vw] font-bold tracking-tight text-gradient font-display mb-[1.5vw]">
          Get Started Today
        </motion.h2>
        <motion.p variants={itemVariants} className="text-[2vw] text-[var(--color-accent)] font-mono tracking-widest uppercase">
          yoursite.com
        </motion.p>
      </motion.div>
    </motion.div>
  );
}
```

## Pattern 6: Testimonial / Quote

Single centered quote with attribution.

```tsx
import { motion } from 'framer-motion';
import { sceneTransitions, containerVariants, itemVariants } from '@/lib/video/animations';
import { Quote } from 'lucide-react';

export function SceneTestimonial() {
  return (
    <motion.div
      className="absolute inset-0 flex items-center justify-center w-full h-full bg-[var(--color-bg-dark)]"
      {...sceneTransitions.crossDissolve}
    >
      <motion.div className="z-10 max-w-[60vw] text-center" variants={containerVariants} initial="hidden" animate="visible">
        <motion.div variants={itemVariants}>
          <Quote className="w-[4vw] h-[4vw] text-[var(--color-accent)] mx-auto mb-[2vw] opacity-50" />
        </motion.div>
        <motion.blockquote variants={itemVariants} className="text-[2.5vw] font-display leading-relaxed mb-[2vw]">
          "This transformed how our team works with AI."
        </motion.blockquote>
        <motion.div variants={itemVariants} className="text-[1.5vw] text-[var(--color-text-secondary)]">
          — Jane Doe, CEO of Company
        </motion.div>
      </motion.div>
    </motion.div>
  );
}
```

## Background Treatments

Always include a background. Options:

1. **Gradient overlay on image**: `bg-gradient-to-t from-dark via-transparent to-dark`
2. **Animated glow blob**: Large blurred circle with `animate={{ scale, opacity }}` on loop
3. **Subtle background image**: Low opacity with `mix-blend-screen`
4. **Radial gradient**: `bg-gradient-radial from-accent/10 to-transparent`
5. **Grid pattern**: CSS background-image with subtle grid lines
