page 50104 "EMS Expense List"
{
    ApplicationArea = All;
    Caption = 'Expense List';
    CardPageId = "EMS Expense Card";
    Editable = false;
    PageType = List;
    SourceTable = "EMS Expense";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Expense No."; Rec."Expense No.")
                {
                    ApplicationArea = All;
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewExpense)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page "EMS Expense Card";
                RunPageMode = Create;
            }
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
}
