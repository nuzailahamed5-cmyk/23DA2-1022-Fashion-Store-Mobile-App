---
name: HypeVault
colors:
  surface: '#fcf9f8'
  surface-dim: '#dcd9d9'
  surface-bright: '#fcf9f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f2'
  surface-container: '#f0eded'
  surface-container-high: '#eae7e7'
  surface-container-highest: '#e5e2e1'
  on-surface: '#1c1b1b'
  on-surface-variant: '#5a4136'
  inverse-surface: '#313030'
  inverse-on-surface: '#f3f0ef'
  outline: '#8e7164'
  outline-variant: '#e2bfb0'
  surface-tint: '#a04100'
  primary: '#a04100'
  on-primary: '#ffffff'
  primary-container: '#ff6b00'
  on-primary-container: '#572000'
  inverse-primary: '#ffb693'
  secondary: '#5f5e5e'
  on-secondary: '#ffffff'
  secondary-container: '#e5e2e1'
  on-secondary-container: '#656464'
  tertiary: '#645d53'
  on-tertiary: '#ffffff'
  tertiary-container: '#a0988d'
  on-tertiary-container: '#363128'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdbcc'
  primary-fixed-dim: '#ffb693'
  on-primary-fixed: '#351000'
  on-primary-fixed-variant: '#7a3000'
  secondary-fixed: '#e5e2e1'
  secondary-fixed-dim: '#c9c6c5'
  on-secondary-fixed: '#1c1b1b'
  on-secondary-fixed-variant: '#474646'
  tertiary-fixed: '#ebe1d4'
  tertiary-fixed-dim: '#cec5b9'
  on-tertiary-fixed: '#1f1b13'
  on-tertiary-fixed-variant: '#4c463d'
  background: '#fcf9f8'
  on-background: '#1c1b1b'
  surface-variant: '#e5e2e1'
typography:
  headline-xl:
    fontFamily: Epilogue
    fontSize: 32px
    fontWeight: '700'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Epilogue
    fontSize: 24px
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Epilogue
    fontSize: 20px
    fontWeight: '600'
    lineHeight: '1.2'
  body-lg:
    fontFamily: Epilogue
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.5'
  body-md:
    fontFamily: Epilogue
    fontSize: 14px
    fontWeight: '400'
    lineHeight: '1.5'
  label-lg:
    fontFamily: Epilogue
    fontSize: 14px
    fontWeight: '600'
    lineHeight: '1.0'
  label-sm:
    fontFamily: Epilogue
    fontSize: 12px
    fontWeight: '500'
    lineHeight: '1.0'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 32px
  margin: 20px
  gutter: 12px
---

## Brand & Style

The design system is built to evoke the adrenaline and exclusivity of high-end streetwear drops. It targets a Gen-Z and Millennial audience that values curation, speed, and status. The aesthetic is a fusion of **High-Contrast Boldness** and **Modern Minimalism**, utilizing heavy blacks and vibrant oranges to create a "loud" visual hierarchy that remains sophisticated through generous whitespace and premium photography.

The emotional response should be one of urgency and desire. This is achieved through large-scale product imagery, high-energy color accents, and a mobile-first interface that prioritizes seamless "thumb-driven" interactions.

## Colors

The palette revolves around a "Sand and Lava" concept. The background uses a warm, premium beige (**#F3E9DC**) instead of a sterile white to provide a more editorial, high-fashion feel. 

- **Primary:** A vibrant, saturated orange used for calls to action, price highlights, and active states to drive conversion.
- **Secondary:** A deep, near-black used for container cards and text, providing a heavy anchor for the lighter background.
- **Surface:** White is used sparingly for product cards within the beige environment to create a clean, "gallery" look.
- **Accents:** Feedback colors (success/error) should remain secondary to the primary orange, utilizing muted tones to avoid clashing with the high-energy brand color.

## Typography

This design system utilizes **Epilogue** across all levels to maintain a cohesive, contemporary editorial look. The typography is characterized by tight letter-spacing in headlines and a distinct weight contrast between titles and body copy.

Headlines should be aggressive and bold to command attention, while body text remains clean and legible. Use the "Label-sm" style for metadata like category tags or brand names to create a structured, "catalog" feel.

## Layout & Spacing

The layout follows a **fluid grid** model optimized for mobile devices. On mobile, a 2-column or 4-column grid is used for product feeds, with a 20px outer margin to ensure content feels contained and premium.

Spacing follows an 8pt rhythm, though a 4px "base" is permitted for tight component internals. Large vertical gaps (32px+) should be used between sections to allow the product photography to breathe and to prevent the interface from feeling cluttered.

## Elevation & Depth

Depth in this design system is created through **Tonal Layering** and **Soft Ambient Shadows** rather than traditional skeuomorphism.

- **Level 1:** The warm beige background acts as the canvas.
- **Level 2:** Product cards and banners sit on top with very soft, diffused shadows (10% opacity, large blur) to create a subtle lift.
- **Level 3:** Black cards and bottom navigation bars are treated as "High Depth" elements, using darker fills rather than shadows to create visual weight and focus.
- **Interactive:** Buttons should feel tactile; a slight scale-down (95%) on press is preferred over shadow changes.

## Shapes

The design system uses a **Rounded** shape language to soften the aggressive color palette and create a friendly, approachable premium feel. 

- **Primary Cards:** Use `rounded-xl` (1.5rem / 24px) to create a modern, "app-like" container look.
- **Buttons & Inputs:** Use pill-shaped (fully rounded) edges to emphasize touch-friendliness and separate them from structural layout cards.
- **Icons:** Should feature slightly rounded terminals to match the font's geometry.

## Components

### Buttons
Primary buttons are pill-shaped, filled with vibrant orange, and use bold black or white text. Secondary buttons should be transparent with a thin 1px border or a light tint of the background color.

### Cards
Cards are the core of this design system. Product cards should have a white or light-grey background to let the product colors pop. Black cards are reserved for "Marketing Banners" or "Call to Action" sections to provide maximum contrast against the beige background.

### Navigation
A floating bottom navigation bar is recommended. It should have a high-contrast background (black) with the primary orange used for the active state or a central "Quick Action" (like the Cart).

### Inputs & Selection
Text inputs should be clean with subtle borders. For color selection, use large circular chips that provide a clear visual representation of the product variant. Selection states (size, color) must be highlighted with a thick orange border.

### Feedback & Interaction
Use micro-interactions for adding to cart, such as the button expanding or a small haptic-style animation. Use "skeleton" loaders that mimic the rounded card shapes to maintain the visual rhythm during data fetching.