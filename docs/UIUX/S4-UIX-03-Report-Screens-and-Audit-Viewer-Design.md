# S4-UIX-03 — Report Screens and Audit Viewer Design

**Category:** UI/UX Design
**Scope:** Seven Report Screens, Filters, Print / Save as PDF, and Audit Viewer
**Status:** Proposed Design Specification

## 1. Objective

Define the user interface and interaction requirements for the Hope Inc. ERP reporting module and audit viewer.

The design covers:

- Seven report screens.
- Report filtering and search controls.
- Report result presentation.
- Print functionality.
- Save as PDF functionality.
- Audit log viewing and filtering.
- Responsive and accessible layouts.

This document is a proposed design specification. Actual report names, fields, data sources, and permissions must be confirmed against approved ERP requirements.

## 2. General Report Module Layout

Each report screen should use a consistent structure.

### 2.1 Page Header

Include:

- Report title.
- Short report description.
- Breadcrumb or navigation context.
- Print action.
- Save as PDF action.

### 2.2 Filter Panel

The filter area should be positioned above the report results.

Potential filter controls include:

- Date range.
- Start date and end date.
- Search keyword.
- Status.
- Category or record type.
- Department or responsible user, where applicable.
- Other report-specific filters.

Only filters relevant to the selected report should be displayed.

### 2.3 Report Actions

Provide the following actions where supported:

- Apply Filters.
- Clear Filters.
- Print.
- Save as PDF.
- Refresh Report.

Actions should have clear labels and appropriate loading or disabled states.

## 3. Seven Report Screens

The application should provide seven report screens using a consistent layout and reusable components.

The exact names and data fields must be confirmed with the project requirements.

### Report 1

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 2

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 3

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 4

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 5

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 6

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

### Report 7

- Report title and description.
- Applicable filters.
- Summary information, if required.
- Data table or report visualization.
- Print and Save as PDF actions.

## 4. Filter Interaction Design

### 4.1 Filter Behavior

- Users can select applicable filter values.
- Date ranges should have clear start and end date controls.
- Users can apply multiple filters together.
- Clear Filters restores the default filter state.
- Applied filters should remain visible.
- Invalid date ranges should produce understandable validation messages.
- Loading feedback should appear while report data is being retrieved.

### 4.2 Filter States

Document the following states:

- Default.
- Selected.
- Focused.
- Disabled.
- Invalid.
- Applied.

### 4.3 Filter Layout

Desktop:
- Arrange frequently used filters in a horizontal or organized grid layout.
- Keep Apply Filters and Clear Filters easy to locate.

Tablet:
- Allow filters to wrap into multiple rows.

Mobile:
- Use a compact stacked layout.
- Keep filter actions accessible.
- Avoid horizontal overflow.

## 5. Report Results Presentation

Report results should be organized and easy to understand.

### 5.1 Report Header

Display:

- Report name.
- Selected reporting period, if applicable.
- Applied filters.
- Generation date and time, where supported.

### 5.2 Report Content

Depending on the report requirements, use:

- Tables.
- Summary cards.
- Totals and subtotals.
- Charts or visual summaries.
- Grouped records.

Do not introduce charts or summary metrics unless the report data supports them.

### 5.3 Table Requirements

- Clear column headings.
- Consistent row spacing.
- Readable data formatting.
- Appropriate alignment for dates and numeric values.
- Empty state when no records match the filters.
- Loading and error states.
- Pagination when necessary.

## 6. Print and Save as PDF

### 6.1 Print

The Print action should:

1. Use the currently selected report.
2. Respect the applied filters.
3. Present a print-friendly layout.
4. Include the report title and relevant reporting period.
5. Avoid unnecessary navigation and interface controls in the printed output.
6. Preserve readable table headings and page structure.

### 6.2 Save as PDF

The Save as PDF action should:

1. Generate or open a PDF using the supported application workflow.
2. Preserve the currently applied filters.
3. Include the report title and relevant metadata.
4. Maintain readable text and table formatting.
5. Handle long tables and page breaks appropriately.
6. Provide feedback if PDF generation fails.

### 6.3 Export States

Document these states:

- Ready.
- Generating.
- Completed.
- Failed.
- Disabled.

Avoid suggesting that an export succeeded until the application confirms completion.

## 7. Audit Viewer Design

The audit viewer provides an interface for authorized users to inspect recorded system activities.

### 7.1 Audit Viewer Header

Include:

- Page title: Audit Viewer.
- Short explanation of the page.
- Search and filtering controls.
- Refresh action, where supported.

### 7.2 Audit Log Table

Proposed columns, subject to actual audit data availability:

| Column | Description |
|---|---|
| Timestamp | Date and time of the recorded event |
| User | Account associated with the event |
| Action | Recorded action or event type |
| Module | Related ERP module |
| Record Reference | Identifier of the affected record, if available |
| Result | Event outcome, if recorded |
| Details | Action to inspect available event information |

### 7.3 Audit Filters

Potential filters include:

- Date and time range.
- User.
- Action type.
- Module.
- Record reference.
- Result or outcome, if available.

Filters must reflect fields actually stored by the audit system.

### 7.4 Audit Record Details

Selecting a log entry should open a detail view or dialog.

Potential information:

- Event timestamp.
- Associated user.
- Action description.
- Related module.
- Record reference.
- Available event metadata.
- Before-and-after values, only when captured by the audit system.

Sensitive information should not be unnecessarily exposed.

### 7.5 Audit Viewer States

- Loading.
- Records available.
- No records found.
- Error loading records.
- Detail view open.
- Access denied.

### 7.6 Audit Permissions

- Restrict audit access to authorized roles.
- Respect existing ERP permissions.
- Avoid exposing sensitive information to unauthorized users.
- Do not provide edit or delete controls unless explicitly required and approved.
- Record access or export events if required by the audit policy.

## 8. Visual Design Requirements

Maintain consistency with the existing Hope Inc. ERP interface.

- Use established application typography.
- Follow existing color and spacing conventions.
- Use consistent button styles.
- Maintain readable table layouts.
- Use clear status indicators.
- Keep report filters visually organized.
- Distinguish primary actions from secondary actions.
- Maintain consistent modal and dialog behavior.

Exact colors, font values, and component styles should follow the approved design system.

## 9. Responsive Design

### Desktop

- Provide a full report layout.
- Display filters in an organized grid or horizontal arrangement.
- Preserve table readability.

### Tablet

- Allow filter controls to wrap.
- Adjust table presentation to the available width.
- Keep important report actions accessible.

### Mobile

- Stack filter controls vertically.
- Use responsive table behavior.
- Ensure dialogs fit within the viewport.
- Keep Print and Save as PDF actions accessible.
- Avoid unnecessary horizontal scrolling.

## 10. Accessibility Requirements

- Provide labels for all filter controls.
- Ensure visible keyboard focus.
- Use descriptive action labels.
- Maintain sufficient color contrast.
- Do not communicate status using color alone.
- Provide understandable validation and error messages.
- Preserve logical keyboard navigation.
- Ensure tables have meaningful headings.

## 11. Developer Handoff Requirements

For each report screen, provide:

- Confirmed report name.
- Report purpose.
- Required data fields.
- Applicable filters.
- Expected result layout.
- Empty, loading, and error states.
- Print behavior.
- PDF export behavior.
- Permission requirements.
- Responsive behavior.

For the audit viewer, provide:

- Confirmed audit event fields.
- Search and filter requirements.
- Detail view requirements.
- Access restrictions.
- Sensitive-data handling requirements.

Implementation should reuse existing components where appropriate and follow current frontend conventions.

## 12. Design Review Checklist

### Reports

- [ ] Seven report screens are represented.
- [ ] Report names are confirmed.
- [ ] Filters match the report requirements.
- [ ] Result layouts are consistent.
- [ ] Empty, loading, and error states are covered.
- [ ] Print behavior is documented.
- [ ] Save as PDF behavior is documented.

### Audit Viewer

- [ ] Audit table columns are confirmed.
- [ ] Search and filter behavior is documented.
- [ ] Record details are defined.
- [ ] Permissions are addressed.
- [ ] Sensitive information is protected.
- [ ] Empty and error states are covered.

### General

- [ ] Responsive layouts are considered.
- [ ] Accessibility requirements are addressed.
- [ ] Existing design system conventions are followed.
- [ ] Developer handoff notes are complete.
- [ ] Stakeholder review is completed.

## 13. Pending Confirmation

The following details require confirmation:

- Official names of all seven reports.
- Data fields and data sources for each report.
- Report-specific filter requirements.
- Required summaries, totals, and visualizations.
- PDF generation and printing implementation.
- Audit event fields and available metadata.
- Audit viewer permissions.
- Whether audit logs can be exported.
- Final design approval.

## 14. Limitations

This document defines the proposed UI/UX requirements for the reporting module and audit viewer.

It does not claim that the seven reports, PDF export functionality, or audit viewer have already been implemented.

All report fields, audit information, permissions, and export behavior must be verified against the actual ERP requirements and backend capabilities.

