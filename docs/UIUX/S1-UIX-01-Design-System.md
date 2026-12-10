# S1-UIX-01 — Hope Inc. ERP Design System

## 1. Overview

This document records the existing Hope Inc. storefront design patterns and core UI components.

Design direction:
- Dark forest-green surfaces
- Mint-green primary accents
- Soft neutral text colors
- Rounded component corners
- Responsive desktop, tablet, and mobile layouts
- Clear hover, disabled, success, and error states

Note: These specifications document the supplied storefront CSS. They should not be treated as universal ERP-wide standards until checked against the other application modules.

## 2. Color System

### Existing colors found in CSS

| Color | Hex / CSS value | Usage |
|---|---|---|
| Mint | `#64e6ac` | Product illustration accent |
| Mint hover | `#75f3bf` | Primary button hover |
| Mint text | `#7af0b8` | Price and success emphasis |
| Dark surface | `#081b15` | Dialog background |
| Deep surface | `#06140f` | Form input background |
| Card surface | `#0a2018` | Cart item background |
| Light text | `#effaf5` | Main text |
| Secondary text | `#b4c7bc` | Supporting text |
| Muted text | `#81978b` | Footer and metadata |
| Error text | `#ffc0b8` | Error feedback |

### Existing CSS variables

The supplied stylesheet references these variables. Their definitions must be verified in the source stylesheet:

- `--store-mint`
- `--store-mint-strong`
- `--store-line`
- `--store-muted`

Do not redefine these tokens without checking their existing values.

## 3. Typography

The supplied CSS uses inherited font families through `font: inherit`.

| Element | Font size | Weight |
|---|---:|---:|
| Primary button | `.82rem` | `700` |
| Cart trigger | `.79rem` | `600` |
| Dialog heading | `clamp(1.35rem, 3vw, 1.8rem)` | `600` |
| Product description | `.9rem` | Inherited |
| Form label | `.75rem` | `600` |
| Supporting text | `.68rem`–`.79rem` | Varies |
| Product price | `1rem`–`1.15rem` | `600` |

Typography guidelines:
- Use consistent heading hierarchy.
- Maintain readable line heights for descriptions.
- Use tabular numerals for prices and quantities.
- Use uppercase or letter spacing only for short labels and product codes.

## 4. Core Components

### 4.1 Primary Button

Selector: `.store-primary-button`

Specifications:
- Minimum height: `44px`
- Horizontal padding: `16px`
- Border radius: `8px`
- Mint background
- Dark foreground text
- Bold text (`700`)
- Hover background: `#75f3bf`
- Disabled state uses reduced opacity and a not-allowed cursor.

### 4.2 Cart Trigger

Selector: `.store-cart-trigger`

Specifications:
- Minimum height: `42px`
- Flex layout with icon and label
- Transparent background
- Hover border and mint text
- Cart count uses a rounded mint-tinted badge.

### 4.3 Dialog

Selector: `.store-dialog`

Specifications:
- Maximum width: `680px`
- Responsive width: `min(680px, calc(100vw - 32px))`
- Maximum height: `calc(100dvh - 32px)`
- Padding: `26px`
- Border radius: `16px`
- Dark surface background
- Scrollable content
- Backdrop uses a dark overlay and blur.

### 4.4 Product Detail Dialog

Selectors:
- `.product-dialog`
- `.product-detail-layout`
- `.product-detail-art`
- `.product-detail-copy`

Specifications:
- Maximum width: `760px`
- Two-column desktop layout
- Single-column mobile layout
- Product artwork uses a dark gradient surface.
- Product facts use dividers and aligned labels and values.

### 4.5 Shopping Cart

Selectors:
- `.store-cart-dialog`
- `.cart-item`
- `.quantity-controls`
- `.cart-summary`
- `.cart-empty-state`

Specifications:
- Side-panel layout on desktop
- Bottom-sheet layout on small screens
- Scrollable cart item area
- Quantity controls and remove action
- Empty state with explanatory text
- Total price emphasized using mint.

### 4.6 Form Controls

Selectors:
- `.store-form-field`
- `.store-checkbox`
- `.store-password-toggle`

Specifications:
- Minimum input height: `43px`
- Padding: `12px`
- Border radius: `8px`
- Dark input background
- Light text and muted placeholders
- Mint accent for checkboxes and focus-related interaction styling.

### 4.7 Alerts and Feedback

Selectors:
- `.account-status-message`
- `.store-toast`
- `.cart-feedback`

States:
- Default informational feedback
- Success feedback using mint-green text
- Error feedback using soft red text
- Toast notification uses a dark surface and mint border.

### 4.8 Account Components

Selectors:
- `.account-dialog`
- `.account-identity`
- `.account-avatar`
- `.account-profile-actions`

Specifications:
- Compact account dialog
- Circular avatar
- Identity and role hierarchy
- Responsive spacing and text wrapping.

## 5. Interaction States

| State | Existing behavior |
|---|---|
| Default | Dark surface and standard text |
| Hover | Mint accent, border, or background change |
| Disabled | Reduced opacity and not-allowed cursor |
| Success | Mint-green feedback |
| Error | Soft red feedback |
| Empty | Centered icon and explanatory text |
| Loading | Document the actual implementation when verified |

Keyboard focus behavior should be checked in the component markup and browser before declaring it complete.

## 6. Responsive Behavior

The supplied stylesheet defines three responsive ranges:

| Breakpoint | Behavior |
|---|---|
| `max-width: 1000px` | Product grid changes to three columns |
| `max-width: 760px` | Two-column product grid; product detail becomes one column |
| `max-width: 520px` | Single-column hero, compact controls, cart becomes bottom sheet, forms become one column |

Responsive guidelines:
- Avoid horizontal overflow.
- Keep interactive controls usable on touch screens.
- Preserve readable text and spacing.
- Adapt dialogs and navigation to smaller viewports.

## 7. Accessibility

Existing CSS includes:
- Disabled cursor states
- Semantic success and error color distinctions
- Reduced-motion support using `prefers-reduced-motion`
- Readable text contrast intent
- Clear interactive hover feedback

Further verification required:
- Keyboard navigation
- Visible focus indicators
- Accessible names for icon-only buttons
- Color contrast testing
- Screen-reader announcements for dynamic cart and form feedback

## 8. Motion

The stylesheet uses short transitions for button interactions.

The `prefers-reduced-motion: reduce` media query reduces animation and transition durations and disables smooth scrolling.

## 9. Developer Handoff

Before implementing shared design tokens across all ERP modules:
1. Verify the source definitions of all `--store-*` variables.
2. Review the dashboard and administration styles.
3. Confirm the approved brand font and global typography.
4. Compare component behavior across modules.
5. Avoid replacing existing permission or application logic while changing presentation.

## 10. Validation Checklist

- [ ] Verify color variable definitions.
- [ ] Verify global font family.
- [ ] Review dashboard and administration components.
- [ ] Test desktop, tablet, and mobile layouts.
- [ ] Verify keyboard focus and accessibility.
- [ ] Verify disabled, success, and error states.
- [ ] Review consistency with the Student Guide.
- [ ] Attach implementation screenshots or review evidence.

## 11. Source

Based on the storefront CSS supplied for S1-UIX-01.

This document records observed implementation patterns; unverified global design decisions remain subject to project approval.
