# Design System Document: The Sentinel Paradigm

## 1. Overview & Creative North Star
### Creative North Star: "The Digital Archivist"
This design system moves beyond a utility-grade history saver to create a high-security, editorial-grade "vault" for your digital footprint. We reject the "flat" nature of standard Material 3 in favor of **Tonal Depth and Architectural Layering**. 

The "Sentinel Paradigm" treats notifications not as disposable alerts, but as valuable data artifacts. The aesthetic breaks the traditional "list-on-background" template by using **intentional asymmetry**, **overlapping glass surfaces**, and **authoritative typography scales**. By leaning into high-contrast Electric Blue and deep blacks, we evoke a sense of premium security and "cyber-chic" sophistication.

---

## 2. Colors: Depth Over Definition
Our palette is rooted in the deep void of `#0A0A0A`, using light only to highlight importance or state changes.

### The "No-Line" Rule
**Explicit Instruction:** Designers are prohibited from using 1px solid borders to section content. Boundaries must be defined solely through background color shifts.
*   **Good:** A `surface-container-low` card sitting on a `surface` background.
*   **Forbidden:** A `#FFFFFF` 1px border surrounding a list item.

### Surface Hierarchy & Nesting
Treat the UI as physical layers of smoked glass. 
*   **Base:** `background` (#131313) is the floor.
*   **Secondary Sections:** Use `surface_container_low` (#1c1b1b) for grouped background areas.
*   **Interactive Elements:** Use `surface_container_high` (#2a2a2a) for individual notification cards to create a "lifted" effect.

### The "Glass & Gradient" Rule
To achieve the "Premium Vault" feel, use **Glassmorphism** for floating action buttons (FABs) and top navigation bars. 
*   **Formula:** `surface_variant` @ 60% opacity + 20px Backdrop Blur.
*   **Signature Textures:** Main Action buttons (CTAs) should utilize a subtle linear gradient: `primary` (#adc6ff) to `primary_container` (#4d8eff) at a 135° angle. This adds "soul" and prevents the UI from feeling statically flat.

---

## 3. Typography: The Editorial Edge
We utilize a pairing of **Manrope** for structural authority and **Inter** for data clarity.

*   **Display (Manrope):** Used for large "Vault Status" numbers or hero headings. The wide stance of Manrope suggests stability.
*   **Headline (Manrope):** Used for primary section titles. Use `headline-sm` (1.5rem) with tighter letter spacing (-2%) for a "Security Terminal" look.
*   **Body (Inter):** All notification content uses Inter. It is chosen for its high legibility in dense data environments.
*   **Label (Inter):** Use `label-sm` (0.6875rem) in `tertiary` (#ebc23e) for metadata like "Time Received" or "App Source" to provide a sharp, high-contrast focal point.

---

## 4. Elevation & Depth: Tonal Layering
In this system, shadows are a secondary thought; **tonal shifts are the primary engine of hierarchy.**

### The Layering Principle
Stacking defines priority.
1.  **Level 0 (Background):** `surface_container_lowest` (#0e0e0e).
2.  **Level 1 (Feed Area):** `surface_dim` (#131313).
3.  **Level 2 (Notification Cards):** `surface_container` (#201f1f).
4.  **Level 3 (Pop-ups/Modals):** `surface_bright` (#3a3939).

### Ambient Shadows & The "Ghost Border"
*   **Ambient Shadows:** For floating elements (e.g., a "Clear All" FAB), use a shadow color tinted with `surface_tint` (#adc6ff) at 6% opacity, with a 32dp blur. This mimics a soft blue glow rather than a muddy grey shadow.
*   **Ghost Border Fallback:** If accessibility requires a border, use `outline_variant` (#424754) at **15% opacity**. It should be felt, not seen.

---

## 5. Components: Vault Primitives

### Notification Cards (The Core)
*   **Structure:** No dividers. Use a 12dp bottom margin (`spacing-3`) to separate items.
*   **Shape:** `md` (0.75rem / 12dp) corner radius.
*   **Interaction:** On press, transition background from `surface_container` to `surface_bright`.

### Buttons (The Keys)
*   **Primary:** Gradient fill (`primary` to `primary_container`). Shape: `full`. No shadow.
*   **Secondary:** Ghost style. No background, `outline` text, but use a subtle `surface_container_high` fill on hover/press.

### Input Fields (The Search)
*   **Style:** Minimalist. No bottom line. Use `surface_container_lowest` as a filled background with `xl` (1.5rem) rounded corners.
*   **Focus State:** The text cursor and icon shift to `secondary` (#45d8ed).

### Signature Component: "The Pulse Indicator"
A small, breathing glow effect (using `secondary`) placed next to "Unread" or "Priority" notifications. This uses a 4px circle with a 12px `secondary_container` soft glow to signify "live" data.

### Lists & Scrolling
*   **Rule:** Forbid the use of divider lines.
*   **Alternative:** Use **Vertical Negative Space**. A `1rem` (spacing-4) gap between cards is the standard for maintaining the "Premium Editorial" breathing room.

---

## 6. Do’s and Don’ts

### Do
*   **Do** use `tertiary` (#ebc23e) sparingly for high-alert items (e.g., deleted notifications or security warnings).
*   **Do** favor asymmetric layouts in headers (e.g., Title left-aligned, stats right-aligned with different weights).
*   **Do** use `backdrop-blur` on the navigation bar to allow the colors of the notification feed to "bleed" through as the user scrolls.

### Don't
*   **Don't** use pure white (#FFFFFF) for text. Always use `on_surface` (#e5e2e1) to reduce eye strain in the dark theme.
*   **Don't** use standard Material 2 "drop shadows." If it doesn't look like light passing through glass, it doesn't belong.
*   **Don't** use 100% opaque borders. They break the "Vault" immersion and make the UI feel like a generic template.