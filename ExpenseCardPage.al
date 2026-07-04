page 50103 "EMS Expense Card"
{
    ApplicationArea = All;
    Caption = 'Expense Card';
    PageType = Card;
    SourceTable = "EMS Expense";
    UsageCategory = Documents;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Expense No."; Rec."Expense No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field("Expense Date"; Rec."Expense Date")
                {
                    ApplicationArea = All;
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created DateTime"; Rec."Created DateTime")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SubmitExpense)
            {
                ApplicationArea = All;
                Caption = 'Submit';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ExpenseMgt: Codeunit "EMS Expense Management";
                begin
                    ExpenseMgt.SubmitExpense(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ApproveExpense)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ExpenseMgt: Codeunit "EMS Expense Management";
                begin
                    ExpenseMgt.ApproveExpense(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(RejectExpense)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ExpenseMgt: Codeunit "EMS Expense Management";
                begin
                    ExpenseMgt.RejectExpense(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Expense Date" := WorkDate();
    end;
}
