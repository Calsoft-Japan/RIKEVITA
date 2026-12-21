/// <summary>
/// Page RV IQC Subform (ID 50510)
/// FDD039 2026/02/23: New. (Mike)
/// </summary>
page 50510 "RV IQC Subform"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "RV QC Line";
    SourceTableView = where("QC Type" = filter(IQC));
    AutoSplitKey = true;
    DelayedInsert = true;
    InsertAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(Line)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("QC No."; Rec."QC No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("QC Type"; Rec."QC Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("QC Specification Name"; Rec."QC Specification Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("QC Parameter Name"; Rec."QC Parameter Name")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        Rec.SetQCLineEnable(TypeEnable, ValueTableTypeEnable);
                    end;

                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Editable = TypeEnable;
                }
                field("Value Table Type"; Rec."Value Table Type")
                {
                    ApplicationArea = All;
                    Editable = ValueTableTypeEnable;
                }
                field("QC Value"; Rec."QC Value")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        SetCheckStatusStyle();
                    end;
                }
                field("Check Status"; Rec."Check Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = CheckStatusStyleExpr;
                }
                field("Minimum Value"; Rec."Minimum Value")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Maximum Value"; Rec."Maximum Value")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("QC Result 1"; Rec."QC Result 1")
                {
                    ApplicationArea = All;
                }
                field("QC Result 2"; Rec."QC Result 2")
                {
                    ApplicationArea = All;
                }
                field("Comment"; Rec."Comment")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetQCLineEnable(TypeEnable, ValueTableTypeEnable);
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.SetQCLineEnable(TypeEnable, ValueTableTypeEnable);
        SetCheckStatusStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        Rec.SetQCLineEnable(TypeEnable, ValueTableTypeEnable);
        SetCheckStatusStyle();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetQCLineEnable(TypeEnable, ValueTableTypeEnable);
    end;

    var
        TypeEnable: Boolean;
        ValueTableTypeEnable: Boolean;
        CheckStatusStyleExpr: Text;

    local procedure SetCheckStatusStyle()
    begin
        if Rec."Check Status" = Rec."Check Status"::FAILED then
            CheckStatusStyleExpr := 'Unfavorable'
        else
            CheckStatusStyleExpr := 'Standard';
    end;
}