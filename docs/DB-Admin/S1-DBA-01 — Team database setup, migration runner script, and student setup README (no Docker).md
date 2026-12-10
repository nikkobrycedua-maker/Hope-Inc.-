# S1-DBA-01 — Team Database Setup, Migration Runner Script, and Student Setup README (No Docker)

## 1. Task Overview

**Issue:** #29  
**Role:** Database Administrator (DB Admin)  
**Sprint:** Sprint 1 (Week 1)  
**Branch:** `db/s1-dba-01`  
**Environment:** Supabase / PostgreSQL  
**Container requirement:** No Docker

### Objective

Establish a consistent and documented database setup process for the Hope Inc. ERP project.

The database administration deliverables must support:

1. Team database setup and configuration.
2. Safe and repeatable database migrations.
3. A PowerShell migration runner.
4. A student-friendly database setup procedure.
5. Database validation and verification.
6. Protection of existing records and database credentials.
7. Documentation of testing results and implementation evidence.

All implementation decisions must follow the Hope Inc. ERP Student Guide, the existing repository structure, and approved project decisions.

---

## 2. Preliminary Review and Requirements

Before making database changes, review the existing project.

### 2.1 Repository inspection

Inspect the following:

- Root `README.md`.
- Hope Inc. ERP Student Guide.
- Existing database schema and SQL files.
- Existing Supabase configuration.
- Existing migration files and migration history.
- Database-related environment variable examples.
- Application features that depend on database tables.
- Existing audit, index, seed, and backup scripts.

### 2.2 Dependency review

Identify the application features that depend on the database.

Verify:

- Existing table names and column definitions.
- Primary key and foreign key relationships.
- Required and optional fields.
- Unique constraints.
- Default values.
- Existing indexes.
- Row Level Security (RLS) policies, where applicable.
- Application queries and expected database relationships.

Do not introduce a new schema that conflicts with the existing application.

### 2.3 Supabase project review

Before applying any migration:

1. Identify the correct Supabase project.
2. Verify the configured project reference.
3. Inspect the existing migration files.
4. Check the migration history.
5. Determine whether local and remote migration histories are consistent.
6. Identify existing records and database objects that must be preserved.

Do not link or modify a production project without confirming the intended environment and authorization.

---

## 3. Team Database Setup

### 3.1 Prerequisites

Each team member must have:

- Windows 10 or Windows 11.
- PowerShell.
- Git.
- Access to the Hope Inc. ERP repository.
- An authorized Supabase account.
- Supabase CLI installed and accessible through the terminal.
- A code editor such as Visual Studio Code.
- The project-approved database configuration.

Docker is not required for this workflow.

### 3.2 Verify installed tools

Run the following commands:

```powershell
git --version
supabase --version
node --version
npm --version
```

Verify that each required command is recognized.

If a command is unavailable, install the corresponding tool according to its official documentation and the project's approved development environment.

### 3.3 Repository setup

Clone the repository if it has not already been cloned:

```powershell
git clone https://github.com/nikkobrycedua-maker/Hope-Inc.-.git

cd Hope-Inc.-
```

If the repository is already available locally, navigate to the existing repository instead of cloning it again.

Inspect the repository:

```powershell
git status
git branch
git pull
```

### 3.4 Environment configuration

Use the project's existing environment-variable conventions.

Create a local environment file only if required by the application and documented in its setup guide.

Example configuration structure:

```env
SUPABASE_URL=
SUPABASE_ANON_KEY=
```

Use the actual variable names expected by the application.

Security requirements:

- Never commit `.env` files containing credentials.
- Never expose a Supabase service-role key in frontend code.
- Never publish database passwords or access tokens.
- Keep local environment files excluded through `.gitignore`.
- Use only authorized credentials and project access.
- Use the least privileged access appropriate to the task.

A public or publishable client key must not be treated as a replacement for database authorization policies.

---

## 4. Database Migration Management

### 4.1 Migration principles

Database changes must be version-controlled and reproducible.

Each migration should:

1. Have a unique, chronological filename.
2. Describe one logical database change.
3. Use valid PostgreSQL syntax.
4. Preserve existing records.
5. Respect existing relationships and constraints.
6. Be reviewed before execution.
7. Include a clear purpose and verification procedure.

Use the repository's existing migration directory and naming conventions.

Do not create duplicate migrations for changes that are already implemented.

### 4.2 Migration safety

The following operations require particular attention:

- `DROP TABLE`
- `DROP COLUMN`
- `TRUNCATE`
- `DELETE`
- `CASCADE`
- Database resets
- Changes to primary or foreign keys
- Changes to existing constraints

Never use destructive statements simply to make a migration succeed.

Before an approved destructive change:

1. Identify affected database objects.
2. Determine the impact on existing records.
3. Confirm the change is explicitly approved.
4. Verify that a suitable backup or recovery procedure exists.
5. Document the reason and expected consequences.
6. Obtain the necessary authorization.

Prefer additive and backward-compatible changes whenever possible.

### 4.3 Migration review procedure

Before applying a migration:

```powershell
git status
git diff
```

Review the migration SQL manually.

Check:

- SQL syntax.
- Table and column references.
- Primary and foreign key relationships.
- Constraint compatibility.
- Index definitions.
- RLS implications.
- Existing application dependencies.
- Potential data loss.
- Whether the migration has already been applied.

Do not assume that a migration is safe merely because it executes without errors.

### 4.4 Applying migrations

Use the project's existing Supabase configuration and approved migration workflow.

For an authorized development environment, the Supabase CLI migration workflow may include:

```powershell
supabase migration list
supabase db push --dry-run
```

Review the migration list and dry-run output before applying anything.

Only apply migrations after confirming:

- The correct project is selected.
- The migration is intended for that environment.
- The migration history is consistent.
- The SQL has been reviewed.
- The operation is authorized.

Do not push remote migrations or change production data without explicit approval.

---

## 5. PowerShell Migration Runner

### 5.1 Purpose

The migration runner is intended to standardize the execution of approved database migrations.

It should help the DB Admin and team members:

- Identify the target environment.
- Check migration files.
- Review pending migrations.
- Execute approved migration commands.
- Capture command output.
- Return meaningful error information.
- Avoid accidental production modifications.

### 5.2 Expected script location

```text
scripts/
└── db/
    └── Invoke-DbMigrations.ps1
```

### 5.3 Expected behavior

The migration runner should:

1. Validate that PowerShell can execute the script.
2. Locate the repository root.
3. Confirm that the Supabase CLI is installed.
4. Confirm that the migration directory exists.
5. Check the configured target environment.
6. Display the available migration status.
7. Provide a dry-run or review step when supported.
8. Require explicit authorization before remote changes.
9. Execute only the approved migration operation.
10. Capture the exit code and execution output.
11. Stop when an operation fails.
12. Display an understandable success or failure message.

### 5.4 Safety requirements

The migration runner must not:

- Automatically reset the database.
- Automatically drop tables.
- Execute destructive SQL without approval.
- Expose credentials in console output.
- Hardcode production credentials.
- Assume that the current project is safe to modify.
- Automatically push migrations to production.

### 5.5 Running the migration runner

Once the script has been implemented, execute it from the repository root:

```powershell
.\scripts\db\Invoke-DbMigrations.ps1
```

Inspect its supported parameters and usage before running environment-specific operations:

```powershell
Get-Help .\scripts\db\Invoke-DbMigrations.ps1 -Full
```

The script's actual parameters and execution behavior must match its implementation.

---

## 6. Student Database Setup Guide

### 6.1 Purpose

The student setup procedure provides a consistent way for developers to prepare their local environment and connect to the approved project database without Docker.

### 6.2 Initial setup

1. Install Git.
2. Install PowerShell.
3. Install the Supabase CLI.
4. Install any additional project prerequisites specified in the root README.
5. Clone the repository.
6. Navigate to the repository directory.
7. Review the database configuration instructions.
8. Obtain authorized Supabase project access.
9. Configure the required local environment variables.

### 6.3 Verify Supabase CLI

Run:

```powershell
supabase --version
```

If the CLI is not recognized, verify its installation and PATH configuration.

### 6.4 Verify project configuration

Inspect the existing Supabase configuration:

```powershell
Get-ChildItem -Force
Get-ChildItem -Path .\supabase -Force
```

Only use paths that actually exist in the repository.

Do not create a new project configuration that overwrites an existing one.

### 6.5 Check migration status

Run:

```powershell
supabase migration list
```

Review the output and report any differences between local and remote migration history.

Do not attempt to repair migration history through destructive operations.

### 6.6 Verify database connectivity

Use the approved project connection method.

Confirm that:

- The project URL is correct.
- Credentials are valid.
- The account has the required permissions.
- The expected database environment is being accessed.
- No unauthorized production modifications are being performed.

### 6.7 Common troubleshooting

| Problem | Recommended action |
|---|---|
| Supabase command not recognized | Verify CLI installation and PATH. |
| Git command not recognized | Verify Git installation. |
| Authentication failure | Check account access and authentication. |
| Incorrect project reference | Verify the project's Supabase configuration. |
| Migration history mismatch | Stop and review local and remote histories. |
| SQL execution failure | Inspect the SQL error and migration dependencies. |
| Permission denied | Request the appropriate authorized access. |
| Missing environment variable | Review the project's environment configuration. |
| Connection failure | Verify project availability and connection settings. |

---

## 7. Database Validation and Verification

All database-related changes must be validated before the pull request is submitted.

### 7.1 SQL validation

Review the SQL files for:

- Valid PostgreSQL syntax.
- Correct table references.
- Valid primary key definitions.
- Valid foreign key relationships.
- Correct data types.
- Appropriate constraints.
- Correct index definitions.
- Compatibility with existing application queries.

### 7.2 Migration validation

Verify:

- Migration filenames follow repository conventions.
- Migration history is consistent.
- No unintended duplicate migrations exist.
- The migration does not unintentionally remove records.
- The migration is repeatable according to the project's migration conventions.
- The expected database objects are present after authorized application.

### 7.3 Application compatibility

Review dependent application features.

Confirm that:

- Existing queries reference valid database objects.
- Required relationships remain intact.
- Existing application functionality is not unintentionally broken.
- Access policies continue to enforce the intended permissions.

### 7.4 Testing evidence

Record actual test results.

| Validation item | Result | Evidence |
|---|---|---|
| Git installation | Pending | Command output |
| Supabase CLI installation | Pending | Version output |
| Migration file review | Pending | Reviewed migration files |
| SQL validation | Pending | Validation output |
| Migration history check | Pending | Migration list |
| Dry-run review | Pending | CLI output |
| Database relationship review | Pending | Schema inspection |
| Application compatibility | Pending | Relevant application tests |
| Security review | Pending | Credential and access review |

Replace Pending only after the corresponding validation has actually been completed.

Do not report a successful migration or database test without evidence.

---

## 8. Backup and Recovery Considerations

Before any authorized database modification:

1. Identify the target environment.
2. Review the current database state.
3. Confirm the available backup or recovery procedure.
4. Determine which records and objects could be affected.
5. Obtain approval for operations that could affect existing data.
6. Document the recovery procedure.

Backup and recovery operations must follow the approved Supabase project configuration and organizational procedures.

Never use a database reset as a substitute for a proper migration or recovery procedure.

---

## 9. Security and Access Management

Database security must be maintained throughout development.

Requirements:

- Keep service-role credentials private.
- Do not commit secrets or private environment files.
- Use environment variables for sensitive configuration.
- Apply appropriate Row Level Security policies.
- Review database permissions.
- Avoid exposing privileged database operations to client-side code.
- Use authorized accounts only.
- Avoid sharing database credentials through GitHub issues or pull requests.

Before committing, inspect:

```powershell
git status
git diff --check
git diff
```

Ensure that no credentials or unrelated files are included.

---

## 10. Git Workflow and Pull Request

### 10.1 Working branch

Use the designated issue branch:

```powershell
git switch db/s1-dba-01
```

### 10.2 Review changes

```powershell
git status
git diff --check
git diff
```

### 10.3 Stage the intended documentation

Stage only the issue-specific documentation and other explicitly approved deliverables.

```powershell
git add "docs/DB-Admin/"
```

If the directory contains unrelated work, stage only the intended files instead.

### 10.4 Commit

Use a descriptive commit message:

```powershell
git commit -m "docs(db): add S1-DBA-01 database setup documentation"
```

### 10.5 Push

```powershell
git push -u origin db/s1-dba-01
```

### 10.6 Pull request requirements

The pull request must:

- Reference issue #29.
- Use the exact issue title.
- Describe the database documentation and related deliverables.
- Explain the migration safety procedures.
- Include actual validation evidence.
- Identify any outstanding blockers.
- Avoid including secrets or unrelated changes.

Pull request title:

**S1-DBA-01 — Team database setup, migration runner script, and student setup README (no Docker)**

---

## 11. Completion Checklist

### Documentation and setup

- [ ] Team database setup documented.
- [ ] Existing database structure reviewed.
- [ ] Supabase project configuration reviewed.
- [ ] Student setup procedure documented.
- [ ] No-Docker setup requirements addressed.

### Migration management

- [ ] Migration conventions reviewed.
- [ ] Existing migration history checked.
- [ ] Migration runner implemented.
- [ ] Migration runner behavior verified.
- [ ] Destructive operations protected.
- [ ] Existing database records preserved.

### Validation and security

- [ ] SQL reviewed.
- [ ] Relationships validated.
- [ ] Application dependencies reviewed.
- [ ] Testing evidence recorded.
- [ ] Credentials protected.
- [ ] No unrelated files or secrets included.

### GitHub submission

- [ ] Changes committed.
- [ ] Feature branch pushed.
- [ ] Pull request opened.
- [ ] Pull request references issue #29.
- [ ] Pull request title matches the issue title.
- [ ] Pull request reviewed and approved.
- [ ] PR link recorded.

---

## 12. Completion Notes

**Issue:** #29

**Pull Request Link:** Pending

**Test/Evidence:** Pending actual validation and test execution.

**Blockers or Follow-up Issues:** To be recorded if applicable.

**Implementation Status:** Documentation prepared; implementation and verification must be confirmed against the repository and approved project requirements.

---

## 13. References

- GitHub Issue #29: https://github.com/nikkobrycedua-maker/Hope-Inc.-/issues/29
- Hope Inc. ERP Repository: https://github.com/nikkobrycedua-maker/Hope-Inc.-
- Supabase Documentation: https://supabase.com/docs
- Supabase CLI Reference: https://supabase.com/docs/reference/cli
- PostgreSQL Documentation: https://www.postgresql.org/docs/

---

**End of S1-DBA-01 Documentation**
