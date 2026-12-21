/// <summary>
/// PAge RV FQC Line List (ID 50544)
/// FDD039 2026/11/26: New. (Mike)
/// </summary>
page 50544 "RV FQC Line List"
{
    Caption = 'FQC Line List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = lists;
    SourceTable = "RV QC Line";
    SourceTableView = where("QC Type" = filter(FQC));
    Editable = false;
    InsertAllowed = false;
    deleteallowed = false;
    modifyallowed = false;
    layout
    {
        area(Content)
        {
            repeater(Line)
            {
                field("Order No."; Rec."FQC Order No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."FQC Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."FQC Item Description")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."FQC Lot No.")
                {
                    ApplicationArea = All;
                }
                /*field("Quantity"; Rec."FQC Quantity")
                {
                    ApplicationArea = All;
                }
                field("UOM"; Rec."FQC UOM")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."FQC Location Code")
                {
                    ApplicationArea = All;
                }*/
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("QC No."; Rec."QC No.")
                {
                    ApplicationArea = All;
                }
                field("QC Type"; Rec."QC Type")
                {
                    ApplicationArea = All;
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
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Value Table Type"; Rec."Value Table Type")
                {
                    ApplicationArea = All;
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
    var
        CheckStatusStyleExpr: Text;

    local procedure SetCheckStatusStyle()
    begin
        if Rec."Check Status" = Rec."Check Status"::FAILED then
            CheckStatusStyleExpr := 'Unfavorable'
        else
            CheckStatusStyleExpr := 'Standard';
    end;
}