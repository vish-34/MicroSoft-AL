# Expense Management System

This project is a small Microsoft Dynamics 365 Business Central AL extension for managing employee expenses.

## Project Structure

- `app.json`: Extension manifest and runtime settings.
- `.vscode/launch.json`: VS Code launch configuration for publishing with `F5`.
- `ExpenseTable.al`: Main table that stores expense records.
- `ExpenseStatusEnum.al`: Enum for Draft, Submitted, Approved, and Rejected.
- `ExpenseCategoryEnum.al`: Enum for Travel, Food, Hotel, Fuel, Office Supplies, and Miscellaneous.
- `ExpenseCardPage.al`: Card page for creating and maintaining expenses.
- `ExpenseListPage.al`: List page that shows all expenses and exposes actions.
- `ExpenseCodeunit.al`: Central business logic for numbering, validation, and workflow transitions.
- `PermissionSet.al`: Permission set for users of the extension.

## How It Works

### Table

The `EMS Expense` table stores:

- Expense No.
- Employee Name
- Expense Date
- Category
- Amount
- Description
- Status
- Created DateTime

### Enums

Enums are used instead of options for better extensibility and readability.

### Pages

- The list page shows the main expense overview.
- The card page allows users to create and edit expenses.
- Submit, Approve, and Reject actions call the codeunit.

### Codeunit

The `EMS Expense Management` codeunit contains:

- Expense number generation
- Employee name validation
- Amount validation
- Submit logic
- Approve logic
- Reject logic

This keeps business logic in one place and avoids duplication.

## Business Rules

- Expense numbers are auto-generated in the format `EXP00001`.
- Employee Name cannot be blank.
- Amount must be greater than zero.
- Only Draft expenses can be submitted.
- Only Submitted expenses can be approved.
- Only Submitted expenses can be rejected.

## Publish the Extension

1. Open the folder in VS Code.
2. Install the **AL Language** extension from Microsoft.
3. Update `.vscode/launch.json` with your sandbox URL and authentication if needed.
4. Run the command `AL: Download Symbols`.
5. Press `F5` to publish the extension.

## Create a Sandbox

You can create a sandbox from the Business Central admin center:

1. Sign in to the Business Central admin center.
2. Create a new sandbox environment.
3. Note the environment URL.
4. Put that URL into `.vscode/launch.json` if your tenant uses a different endpoint.

## Test the Extension

1. Publish with `F5`.
2. Use **Tell Me** in Business Central and search for `Expense List`.
3. Create a new expense.
4. Enter employee name, date, category, amount, and description.
5. Submit the expense.
6. Approve or reject it.

## Useful VS Code Commands

- `AL: Download Symbols`
- `AL: Package`
- `AL: Publish`
- `Developer: Reload Window`

## Notes

- This is a deliberately small version of the solution.
- The numbering logic is simple and suitable for a demo or lightweight internal app.
- For enterprise production scenarios, you may later replace the manual numbering logic with standard No. Series setup.
