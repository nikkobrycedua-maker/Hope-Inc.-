# S1-UIX-02 — Authentication Wireframes

## 1. Document Information

| Field | Details |
|---|---|
| Project | Hope Inc. ERP |
| Issue | #33 |
| Task | S1-UIX-02 — Wireframes: Login, Register, Set/Reset Password |
| Document Type | UI/UX Wireframe Specification |
| Status | Proposed — Pending Review |
| Related Design System | S1-UIX-01 |

## 2. Objective

Define consistent, accessible, and responsive wireframes for the Hope Inc. ERP authentication screens.

The wireframes cover:
- Login
- User registration
- Initial password setup
- Password reset and recovery

These are proposed UI/UX specifications. Actual application behavior and authentication requirements must be verified against the existing implementation before development.

## 3. Design Guidelines

Follow the documented Hope Inc. storefront design direction:

- Dark forest-green surfaces.
- Mint-green primary actions and accents.
- Light primary text and muted supporting text.
- Rounded input fields and buttons.
- Consistent spacing and typography.
- Responsive layouts for desktop, tablet, and mobile.
- Visible keyboard focus indicators.
- Reduced-motion support.

## 4. Login Wireframe

### Desktop Layout

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|              Welcome Back                            |
|       Sign in to access your account                 |
|                                                      |
|       Email Address                                  |
|       [________________________________]             |
|                                                      |
|       Password                                       |
|       [________________________________] [Show]      |
|                                                      |
|       [ ] Remember me (if supported)                 |
|                              Forgot Password?       |
|                                                      |
|       [              SIGN IN              ]          |
|                                                      |
|       Don't have an account? Register                |
|                                                      |
+------------------------------------------------------+
```

### Components

| Component | Description |
|---|---|
| Brand header | Displays Hope Inc. ERP identity |
| Heading | Welcome Back |
| Email field | Accepts the registered email address |
| Password field | Masked password input |
| Password toggle | Shows or hides password |
| Forgot Password | Opens password recovery |
| Sign In button | Submits login form |
| Register link | Opens registration screen |

### States

- Default: Empty login form.
- Validation error: Explain missing or invalid input.
- Authentication error: Display a generic sign-in failure message.
- Loading: Prevent duplicate submissions while processing.
- Success: Continue to the authorized application destination.

## 5. Registration Wireframe

### Desktop Layout

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|                Create an Account                     |
|          Register for a Hope Inc. account            |
|                                                      |
|       Full Name                                      |
|       [________________________________]             |
|                                                      |
|       Email Address                                  |
|       [________________________________]             |
|                                                      |
|       Password                                       |
|       [________________________________] [Show]      |
|                                                      |
|       Confirm Password                               |
|       [________________________________] [Show]      |
|                                                      |
|       [ ] I agree to the applicable terms            |
|                                                      |
|       [              REGISTER              ]         |
|                                                      |
|       Already have an account? Login                 |
|                                                      |
+------------------------------------------------------+
```

### Components

| Component | Description |
|---|---|
| Full Name | User's name, subject to actual registration requirements |
| Email Address | User's email |
| Password | New account password |
| Confirm Password | Re-entered password |
| Terms checkbox | Agreement where required by project policy |
| Register button | Submits registration |
| Login link | Returns to login screen |

### States

- Required-field validation.
- Invalid email feedback.
- Existing-account feedback.
- Password validation feedback based on actual password rules.
- Password mismatch feedback.
- Registration success or pending-verification feedback according to the actual authentication flow.

## 6. Set Password Wireframe

This screen is intended for initial password creation when an account or invitation flow provides a valid setup mechanism.

### Layout

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|                  Set Your Password                   |
|          Create a password for your account          |
|                                                      |
|       New Password                                   |
|       [________________________________] [Show]      |
|                                                      |
|       Confirm Password                               |
|       [________________________________] [Show]      |
|                                                      |
|       Password requirements                          |
|       [ ] Requirements shown according to policy     |
|                                                      |
|       [              SET PASSWORD          ]         |
|                                                      |
+------------------------------------------------------+
```

### Components

- New password field.
- Confirm password field.
- Password visibility toggle.
- Password requirements guidance.
- Set Password action.

### States

- Invalid or missing setup token.
- Expired setup token.
- Password does not meet actual policy.
- Password confirmation mismatch.
- Successful password setup.

Note: Confirm whether initial password setup uses a separate invitation/setup token or the same recovery mechanism. Do not assume both flows are identical.

## 7. Reset Password Wireframes

### 7.1 Request Password Reset

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|                 Forgot Password?                     |
|       Enter your email to request recovery.           |
|                                                      |
|       Email Address                                  |
|       [________________________________]             |
|                                                      |
|       [             SEND RESET LINK         ]         |
|                                                      |
|       Back to Login                                  |
|                                                      |
+------------------------------------------------------+
```

### 7.2 Reset Request Confirmation

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|                 Check Your Email                     |
|                                                      |
|       If the account is eligible, instructions       |
|       will be sent to the submitted email.           |
|                                                      |
|       [              BACK TO LOGIN          ]        |
|                                                      |
+------------------------------------------------------+
```

Use neutral confirmation messaging to avoid unnecessarily revealing whether an email address is registered.

### 7.3 Choose a New Password

```text
+------------------------------------------------------+
|                    HOPE INC. ERP                     |
|                                                      |
|                 Create New Password                  |
|                                                      |
|       New Password                                   |
|       [________________________________] [Show]      |
|                                                      |
|       Confirm Password                               |
|       [________________________________] [Show]      |
|                                                      |
|       [              UPDATE PASSWORD        ]        |
|                                                      |
+------------------------------------------------------+
```

### Reset States

- Valid recovery link or token.
- Invalid recovery token.
- Expired recovery token.
- Already-used recovery token.
- Password mismatch.
- Password policy validation error.
- Successful password update.

The application must reject invalid, expired, or previously consumed recovery tokens according to the configured authentication provider behavior.

## 8. Navigation Flow

```text
                    LOGIN
                      |
          +-----------+-----------+
          |                       |
       REGISTER              FORGOT PASSWORD
          |                       |
    REGISTRATION             ENTER EMAIL
          |                       |
    ACCOUNT CREATED          CHECK EMAIL
          |                       |
    SET PASSWORD             OPEN RESET LINK
          |                       |
          +---------> LOGIN <-----+
                      |
                 AUTHENTICATED
                      |
                  LOGOUT
                      |
                    LOGIN
```

The initial password setup flow may differ depending on the actual account invitation process.

## 9. Responsive Behavior

### Desktop
- Centered authentication panel.
- Comfortable form width.
- Consistent spacing between fields.
- Clear visual hierarchy.

### Tablet
- Reduce outer margins.
- Keep forms readable and centered.
- Prevent controls from overflowing.

### Mobile
- Single-column form layout.
- Full-width primary buttons.
- Comfortable touch targets.
- Inputs remain readable without horizontal scrolling.
- Password visibility controls remain accessible.
- Supporting text wraps naturally.

## 10. Accessibility Requirements

- Every input has a visible label.
- Keyboard users can reach all controls.
- Focus indicators are visible.
- Icon-only controls have accessible names.
- Validation messages are associated with their fields.
- Success and error feedback can be announced to assistive technology.
- Color is not the only way to communicate status.
- Reduced-motion preferences are respected.

## 11. Interaction and Validation Specifications

| Element | Expected UI behavior |
|---|---|
| Text input | Accepts appropriate user input |
| Password input | Masks entered characters by default |
| Show/Hide control | Toggles password visibility |
| Primary button | Provides hover, focus, disabled, and loading states |
| Validation message | Appears near the relevant field |
| Navigation link | Opens the corresponding authentication screen |
| Success feedback | Clearly confirms the completed action |
| Error feedback | Explains the issue without exposing sensitive information |

Actual validation rules and backend responses must be confirmed before implementation.

## 12. Design Consistency

The authentication screens should reuse the documented S1-UIX-01 design direction.

- Reuse existing color tokens where applicable.
- Maintain consistent button styling.
- Use consistent input dimensions and corner radii.
- Preserve the existing global font family.
- Avoid introducing unapproved global design tokens.

## 13. Review Checklist

- [ ] Login wireframe completed.
- [ ] Registration wireframe completed.
- [ ] Initial password setup wireframe completed.
- [ ] Password reset request wireframe completed.
- [ ] Reset confirmation wireframe completed.
- [ ] New password wireframe completed.
- [ ] Navigation flow documented.
- [ ] Desktop layout documented.
- [ ] Tablet layout documented.
- [ ] Mobile layout documented.
- [ ] Validation and feedback states documented.
- [ ] Accessibility requirements documented.
- [ ] Compared with existing authentication implementation.
- [ ] Reviewed against S1-UIX-01 design system.
- [ ] Screenshots or review evidence attached when available.

## 14. Implementation Notes

This document defines proposed wireframes and UI behavior, not completed application functionality.

Before implementation:
1. Inspect the existing login page and authentication components.
2. Verify actual registration and password recovery flows.
3. Confirm the authentication provider's setup and recovery behavior.
4. Review the design with the project team.
5. Keep authentication, authorization, and permission logic unchanged during UI-only work unless separately approved.

## 15. Source

- Hope Inc. ERP repository.
- S1-UIX-01 — Hope Inc. ERP Design System.
- Existing authentication implementation, pending detailed review.

