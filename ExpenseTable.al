table 50100 "EMS Expense"
{
    Caption = 'Expense';
    DataClassification = CustomerContent;
    DrillDownPageId = "EMS Expense List";
    LookupPageId = "EMS Expense List";

    fields
    {
        field(1; "Expense No."; Code[20])
        {
            Caption = 'Expense No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ExpenseMgt: Codeunit "EMS Expense Management";
            begin
                ExpenseMgt.ValidateEmployeeName("Employee Name");
            end;
        }
        field(3; "Expense Date"; Date)
        {
            Caption = 'Expense Date';
            DataClassification = CustomerContent;
        }
        field(4; Category; Enum "EMS Expense Category")
        {
            Caption = 'Category';
            DataClassification = CustomerContent;
        }
        field(5; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;

            trigger OnValidate()
            var
                ExpenseMgt: Codeunit "EMS Expense Management";
            begin
                ExpenseMgt.ValidateAmount(Amount);
            end;
        }
        field(6; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(7; Status; Enum "EMS Expense Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; "Created DateTime"; DateTime)
        {
            Caption = 'Created DateTime';
            DataClassification = SystemMetadata;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Expense No.")
        {
            Clustered = true;
        }
        key(EmployeeDate; "Employee Name", "Expense Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Expense No.", "Employee Name", "Expense Date", Amount, Status)
        {
        }
    }

    trigger OnInsert()
    var
        ExpenseMgt: Codeunit "EMS Expense Management";
    begin
        ExpenseMgt.InitializeExpense(Rec);
    end;
}
