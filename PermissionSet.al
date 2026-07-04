permissionset 50106 "EMS EXPENSE"
{
    Assignable = true;
    Caption = 'Expense Management';

    Permissions =
        tabledata "EMS Expense" = RIMD,
        table "EMS Expense" = X,
        page "EMS Expense Card" = X,
        page "EMS Expense List" = X,
        codeunit "EMS Expense Management" = X;
}
