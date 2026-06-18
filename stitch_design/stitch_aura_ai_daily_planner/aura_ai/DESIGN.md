---
name: Aura AI
colors:
  surface: '#0b1326'
  surface-dim: '#0b1326'
  surface-bright: '#31394d'
  surface-container-lowest: '#060e20'
  surface-container-low: '#131b2e'
  surface-container: '#171f33'
  surface-container-high: '#222a3d'
  surface-container-highest: '#2d3449'
  on-surface: '#dae2fd'
  on-surface-variant: '#c7c4d7'
  inverse-surface: '#dae2fd'
  inverse-on-surface: '#283044'
  outline: '#908fa0'
  outline-variant: '#464554'
  surface-tint: '#c0c1ff'
  primary: '#c0c1ff'
  on-primary: '#1000a9'
  primary-container: '#8083ff'
  on-primary-container: '#0d0096'
  inverse-primary: '#494bd6'
  secondary: '#4edea3'
  on-secondary: '#003824'
  secondary-container: '#00a572'
  on-secondary-container: '#00311f'
  tertiary: '#ffb95f'
  on-tertiary: '#472a00'
  tertiary-container: '#ca8100'
  on-tertiary-container: '#3e2400'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e1e0ff'
  primary-fixed-dim: '#c0c1ff'
  on-primary-fixed: '#07006c'
  on-primary-fixed-variant: '#2f2ebe'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#ffddb8'
  tertiary-fixed-dim: '#ffb95f'
  on-tertiary-fixed: '#2a1700'
  on-tertiary-fixed-variant: '#653e00'
  background: '#0b1326'
  on-background: '#dae2fd'
  surface-variant: '#2d3449'
typography:
  display-time:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-md:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 24px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 24px
  gutter: 16px
  stack-sm: 12px
  stack-md: 24px
  stack-lg: 48px
---

## Brand & Style

The design system is built on a foundation of **Intelligent Minimalism** and **Technological Calm**. It is designed for high-performance individuals who require a focused, distraction-free environment to manage their cognitive load. The aesthetic blends the structured reliability of Material 3 with a modern "Dark Mode" signature.

The visual narrative centers on "The Guided Path"—using light and depth to draw attention to the current moment and the most critical task. The interface feels expansive yet organized, utilizing heavy whitespace (negative space) even in a dark UI to prevent information density from feeling overwhelming. Elements are treated as physical layers of glass and slate, creating a tactile sense of organization.

## Colors

The palette is optimized for deep work and reduced eye strain.
- **Backgrounds:** The primary canvas uses a deep Slate 900 (#0f172a) to provide a limitless, focused environment.
- **Surfaces:** Slate 800 (#1e293b) is used for cards and containers, providing a subtle tonal lift from the background.
- **Primary AI Accent:** Indigo (#6366f1) is the "Aura"—it represents AI agency, intelligence, and active states. It should be used sparingly for maximum impact.
- **Functional Colors:** Emerald, Amber, and Red are reserved for status-driven communication (completion, caution, and blockers) and should never be used decoratively.
- **Typography:** Use Off-white (#f8fafc) for primary content and Slate 400 (#94a3b8) for secondary metadata to maintain a clear visual hierarchy.

## Typography

This design system utilizes **Inter** exclusively to achieve a systematic, utilitarian aesthetic that remains highly readable. 
- **Time Representation:** The `display-time` role is used for clocks and duration tracking, featuring tight letter spacing and a bold weight to anchor the user's schedule.
- **Hierarchy:** Use `label-sm` in uppercase for section headers (e.g., "UPCOMING") to differentiate organizational labels from user-generated content.
- **Readability:** Body text maintains a generous 1.5x line height to facilitate quick scanning of task descriptions.

## Layout & Spacing

The layout follows a **fluid-to-fixed** hybrid approach. 
- **Desktop:** A 12-column grid with a maximum content width of 1280px. Sidebar navigation is fixed at 280px.
- **Mobile:** A single-column layout with 24px horizontal margins to maintain the premium, spacious feel.
- **Rhythm:** An 8px linear scale governs all spacing. Use `stack-md` (24px) for most vertical gaps between independent cards to ensure the "Aura" of each task is respected.

## Elevation & Depth

Depth is used to simulate importance and temporal focus:
- **Level 0 (Background):** Slate 900. The base layer for the application.
- **Level 1 (Default Card):** Slate 800 with a subtle 1px border (#ffffff0a). No shadow, or a very faint 4px blur.
- **Level 2 (Hover/Active):** Slate 800 with a primary-tinted shadow (Indigo, 15% opacity, 20px blur) to make the element appear to glow slightly.
- **Overlays (Modals/AI Chat):** Use **Glassmorphism**. A background blur of 12px with a semi-transparent surface (#1e293b80). This keeps the user's schedule visible in the background, maintaining context while they interact with the AI.

## Shapes

The shape language is friendly yet professional, moving away from corporate sharpness toward organic tech-modernism.
- **Standard Cards:** Use `rounded-xl` (24px) to create a soft, approachable container for tasks.
- **Action Buttons:** Use pill-shapes (full rounding) for primary calls to action to distinguish them from informational cards.
- **Inputs:** Use `rounded-lg` (16px) for form fields and search bars.

## Components

### Buttons
- **Primary:** Indigo background, white text. Pill-shaped. Subtle glow on hover.
- **Ghost:** Transparent background with a 1px Slate 700 border. For secondary navigation.

### Cards (The "Task" Component)
- Tasks are the primary atomic unit. They feature a 24px corner radius.
- Active tasks receive a 2px left-border accent in Indigo.
- Completed tasks drop to 40% opacity with a strikethrough on typography.

### AI Aura Chip
- A small, semi-transparent Indigo pill with a 4px backdrop blur used to indicate "AI-Generated" or "Optimized" suggestions.

### Inputs
- Background: Slate 900 (darker than the card surface).
- Focus State: 2px Indigo border with a subtle outer glow.

### Lists & Timelines
- The timeline is a vertical 2px line in Slate 700.
- The "Current Time" indicator is a horizontal Indigo line with a pulsing dot, cutting across the timeline to create urgency.