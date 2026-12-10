# S2-UIX-01 — Wireframes: Customer Screens

**Issue:** #59
**Category:** UI/UX Design
**Status:** Proposed Wireframe Specification

## 1. Objective

Define the structural wireframes and layout requirements for customer-facing screens in the Hope Inc. application.

The wireframes establish the placement of navigation, page headings, content areas, forms, actions, and feedback components before high-fidelity visual design and implementation.

These are proposed structural specifications, not completed or approved visual mockup assets.

## 2. Design Scope

The proposed customer screens include:

- Customer home or landing page.
- Customer dashboard.
- Customer registration.
- Customer login.
- Customer profile.
- Customer information and records.
- Customer request or service form, if applicable.
- Notifications and feedback states.

Final screen coverage must be confirmed against the approved customer workflow.

## 3. General Layout Structure

Customer-facing screens should use a consistent structure:

1. Header and brand area.
2. Primary navigation.
3. Main content area.
4. Relevant page actions.
5. Footer and supporting links.

The layout should prioritize simple navigation and clear information presentation.

## 4. Customer Home / Landing Page

### Purpose

Introduce the application and guide customers toward the available services.

### Proposed Wireframe

    ------------------------------------------------
    | LOGO                    Login | Register       |
    ------------------------------------------------
    | Home | Services | About | Contact             |
    ------------------------------------------------
    |                                              |
    |              MAIN BANNER                     |
    |       Welcome to Hope Inc.                   |
    |       Short introductory message             |
    |                                              |
    |            [Get Started]                     |
    |                                              |
    ------------------------------------------------
    |               OUR SERVICES                   |
    |                                              |
    |       [Service 1] [Service 2] [Service 3]     |
    |                                              |
    ------------------------------------------------
    |              HOW IT WORKS                    |
    |                                              |
    |       Step 1  ->  Step 2  ->  Step 3          |
    |                                              |
    ------------------------------------------------
    | Footer | Contact | Privacy | Help             |
    ------------------------------------------------

### Layout Requirements

- Display the application identity clearly.
- Provide accessible login and registration actions.
- Present available services using understandable descriptions.
- Use clear calls to action.
- Avoid unnecessary content and visual clutter.

## 5. Customer Registration Screen

### Purpose

Allow new customers to create an account.

### Proposed Wireframe

    ------------------------------------------------
    | LOGO                         Back to Home     |
    ------------------------------------------------
    |                                              |
    |             CREATE ACCOUNT                   |
    |                                              |
    |       Full Name                               |
    |       [____________________________]         |
    |                                              |
    |       Email Address                           |
    |       [____________________________]         |
    |                                              |
    |       Contact Number                          |
    |       [____________________________]         |
    |                                              |
    |       Password                                |
    |       [____________________________]         |
    |                                              |
    |       Confirm Password                        |
    |       [____________________________]         |
    |                                              |
    |       [ Create Account ]                      |
    |                                              |
    |       Already registered? Login              |
    |                                              |
    ------------------------------------------------

### Requirements

- Provide labels for every field.
- Identify required information.
- Display understandable validation messages.
- Provide password visibility controls where supported.
- Show successful registration feedback.
- Explain errors without exposing sensitive information.

## 6. Customer Login Screen

### Purpose

Allow registered customers to access their accounts.

### Proposed Wireframe

    ------------------------------------------------
    | LOGO                         Back to Home     |
    ------------------------------------------------
    |                                              |
    |                 LOGIN                        |
    |                                              |
    |       Email Address                           |
    |       [____________________________]         |
    |                                              |
    |       Password                                |
    |       [____________________________]         |
    |                                              |
    |       [ Sign In ]                             |
    |                                              |
    |       Forgot Password?                        |
    |                                              |
    |       Don't have an account? Register        |
    |                                              |
    ------------------------------------------------

### Requirements

- Clearly identify the login fields.
- Provide appropriate input validation.
- Display understandable authentication errors.
- Provide a password recovery link where supported.
- Show loading feedback during authentication.

## 7. Customer Dashboard

### Purpose

Provide customers with a summary of their account and available activities.

### Proposed Wireframe

    ------------------------------------------------
    | LOGO       Dashboard       Profile | Logout   |
    ------------------------------------------------
    |                                              |
    | Welcome, [Customer Name]                     |
    |                                              |
    |       [Account Summary]                       |
    |       [Current Status]                        |
    |       [Recent Activity]                       |
    |                                              |
    ------------------------------------------------
    |              QUICK ACTIONS                   |
    |                                              |
    |       [View Profile]                          |
    |       [View Records]                          |
    |       [Submit Request]                        |
    |                                              |
    ------------------------------------------------
    |              RECENT ACTIVITY                 |
    |                                              |
    |       Date | Activity | Status                |
    |       --------------------------------       |
    |       Data rows                               |
    |                                              |
    ------------------------------------------------

### Requirements

- Display the customer's name where appropriate.
- Present relevant account information.
- Provide shortcuts to available customer activities.
- Display recent records when supported.
- Respect customer account permissions.

## 8. Customer Profile Screen

### Purpose

Allow customers to view their account information.

### Proposed Wireframe

    ------------------------------------------------
    | Dashboard | Profile | Logout                  |
    ------------------------------------------------
    |                                              |
    |                MY PROFILE                     |
    |                                              |
    |       Full Name                               |
    |       Email Address                           |
    |       Contact Number                          |
    |       Other Approved Profile Fields           |
    |                                              |
    |              [ Edit Profile ]                 |
    |                                              |
    ------------------------------------------------

### Requirements

- Organize profile information into readable sections.
- Provide an edit action only when supported.
- Validate changes before saving.
- Show success or error feedback.
- Protect sensitive account information.

## 9. Customer Records Screen

### Purpose

Allow customers to view records associated with their accounts.

### Proposed Wireframe

    ------------------------------------------------
    | Dashboard | Records | Profile | Logout        |
    ------------------------------------------------
    |                                              |
    |                MY RECORDS                     |
    |                                              |
    |       Search [________________]              |
    |       Filter [________]                       |
    |                                              |
    |       Reference | Date | Status | Action      |
    |       --------------------------------       |
    |       Record 1                               |
    |       Record 2                               |
    |       Record 3                               |
    |                                              |
    |               [Pagination]                   |
    |                                              |
    ------------------------------------------------

### Requirements

- Display only records the customer is authorized to view.
- Provide understandable search and filtering controls.
- Use clear status labels.
- Provide record details where supported.
- Include empty and loading states.

## 10. Customer Request Form

### Purpose

Provide a structured way for customers to submit an available request or service inquiry.

### Proposed Wireframe

    ------------------------------------------------
    | Dashboard | Requests | Profile                |
    ------------------------------------------------
    |                                              |
    |                NEW REQUEST                    |
    |                                              |
    |       Request Type                            |
    |       [____________________________]         |
    |                                              |
    |       Subject                                 |
    |       [____________________________]         |
    |                                              |
    |       Description                             |
    |       [____________________________]         |
    |       [____________________________]         |
    |                                              |
    |       [ Submit Request ]  [ Cancel ]          |
    |                                              |
    ------------------------------------------------

### Requirements

- Use clear field labels.
- Identify required information.
- Validate submitted data.
- Provide submission confirmation.
- Prevent duplicate submissions where supported.

The final fields and workflow must be confirmed against actual application requirements.

## 11. Feedback and System States

Each relevant screen should account for:

### Empty State

Explain when no records or activities are available.

### Loading State

Provide feedback while data or content is being retrieved.

### Error State

Explain the problem and provide an appropriate next action.

### Success State

Confirm successful actions such as registration, profile updates, or request submission.

### Disabled State

Clearly communicate when an action is unavailable.

## 12. Responsive Design Requirements

### Desktop

- Use a clear navigation structure.
- Keep content organized within readable page widths.
- Align forms and content sections consistently.

### Tablet

- Allow navigation and content to adapt to narrower widths.
- Maintain readable spacing.
- Avoid overlapping controls.

### Mobile

- Use compact navigation.
- Stack form fields vertically.
- Ensure buttons remain accessible.
- Prevent unnecessary horizontal scrolling.
- Keep content readable on smaller screens.

## 13. Accessibility Requirements

- Provide labels for all form fields.
- Maintain readable text and sufficient contrast.
- Provide visible keyboard focus indicators.
- Use descriptive action labels.
- Communicate validation errors clearly.
- Do not rely on color alone to convey status.
- Maintain logical keyboard navigation.

## 14. Design Review Checklist

- [ ] Home screen structure is documented.
- [ ] Registration layout is documented.
- [ ] Login layout is documented.
- [ ] Dashboard structure is documented.
- [ ] Profile screen is documented.
- [ ] Records screen is documented.
- [ ] Request form is documented where applicable.
- [ ] Feedback states are included.
- [ ] Responsive behavior is considered.
- [ ] Accessibility requirements are included.
- [ ] Customer permissions are considered.
- [ ] Wireframes are reviewed against approved workflows.

## 15. Pending Confirmation

The following items require validation:

- Exact customer-facing screens in scope.
- Approved customer navigation structure.
- Registration and authentication requirements.
- Customer dashboard information.
- Profile fields and editing permissions.
- Available customer records.
- Request or service submission workflow.
- Customer access permissions.
- Final wireframe and visual design approval.

## 16. Limitations

This document contains proposed structural wireframes and design requirements.

It does not claim that these screens have already been implemented or approved. Final screen content and workflows must be verified against the actual Hope Inc. application and approved project requirements.

