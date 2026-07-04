codeunit 50105 "EMS Expense Management"
{
    procedure InitializeExpense(var Expense: Record "EMS Expense")
    begin
        if Expense."Expense No." = '' then
            Expense."Expense No." := GetNextExpenseNo();

        if Expense."Created DateTime" = 0DT then
            Expense."Created DateTime" := CurrentDateTime();
    end;

    procedure SubmitExpense(var Expense: Record "EMS Expense")
    begin
        Expense.TestField("Expense No.");

        if Expense.Status <> Expense.Status::Draft then
            Error(SubmitOnlyDraftErr);

        ValidateEmployeeName(Expense."Employee Name");
        ValidateAmount(Expense.Amount);

        Expense.Status := Expense.Status::Submitted;
        Expense.Modify(true);
    end;

    procedure ApproveExpense(var Expense: Record "EMS Expense")
    begin
        if Expense.Status <> Expense.Status::Submitted then
            Error(ApproveOnlySubmittedErr);

        Expense.Status := Expense.Status::Approved;
        Expense.Modify(true);
    end;

    procedure RejectExpense(var Expense: Record "EMS Expense")
    begin
        if Expense.Status <> Expense.Status::Submitted then
            Error(RejectOnlySubmittedErr);

        Expense.Status := Expense.Status::Rejected;
        Expense.Modify(true);
    end;

    procedure ValidateAmount(ExpenseAmount: Decimal)
    begin
        if ExpenseAmount <= 0 then
            Error(AmountMustBeGreaterThanZeroErr);
    end;

    procedure ValidateEmployeeName(EmployeeName: Text[100])
    begin
        if StrLen(DelChr(EmployeeName, '<>', ' ')) = 0 then
            Error(EmployeeNameRequiredErr);
    end;

    local procedure GetNextExpenseNo(): Code[20]
    var
        Expense: Record "EMS Expense";
        LastNumber: Integer;
    begin
        Expense.LockTable();

        if Expense.FindLast() then
            LastNumber := ExtractExpenseSequence(Expense."Expense No.");

        LastNumber += 1;
        exit(StrSubstNo(ExpenseNoFormatLbl, PadSequence(LastNumber)));
    end;

    local procedure ExtractExpenseSequence(ExpenseNo: Code[20]): Integer
    var
        NumberText: Text;
        SequenceNumber: Integer;
    begin
        NumberText := CopyStr(ExpenseNo, 4);
        Evaluate(SequenceNumber, NumberText);
        exit(SequenceNumber);
    end;

    local procedure PadSequence(SequenceNumber: Integer): Text[5]
    var
        SequenceText: Text;
        PaddedText: Text;
    begin
        SequenceText := Format(SequenceNumber);
        PaddedText := '00000' + SequenceText;
        exit(CopyStr(PaddedText, StrLen(PaddedText) - 4, 5));
    end;

    var
        AmountMustBeGreaterThanZeroErr: Label 'Amount must be greater than zero.';
        ApproveOnlySubmittedErr: Label 'Only submitted expenses can be approved.';
        EmployeeNameRequiredErr: Label 'Employee Name cannot be blank.';
        ExpenseNoFormatLbl: Label 'EXP%1', Comment = '%1 = zero-padded integer sequence', Locked = true;
        RejectOnlySubmittedErr: Label 'Only submitted expenses can be rejected.';
        SubmitOnlyDraftErr: Label 'Only draft expenses can be submitted.';
}
