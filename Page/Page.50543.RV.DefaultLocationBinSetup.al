/// <summary>
/// Page RV Default LocationBinSetup (ID 50543).
/// FDD039 2026/11/22: New. (Mike)
/// </summary>
page 50543 "RV QC Inspect Stock Bin"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'QC Inspect Stock Bin Relation Setup';
    SourceTable = "RV QC Inspect Stock Bin";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Location Code"; Rec."location Code")
                {
                    ApplicationArea = All;
                    NotBlank = true;
                }
                field("QC Inspect Bin Code"; Rec."QC Inspect Bin Code")
                {
                    ApplicationArea = All;
                    NotBlank = true;
                }
                field("Stock Storage Bin Code"; Rec."Stock Storage Bin Code")
                {
                    ApplicationArea = All;
                }
                field("NC Location Code"; Rec."NC Location Code")
                {
                    ApplicationArea = All;
                }
                field("NC Bin Code"; Rec."NC Bin Code")
                {
                    ApplicationArea = All;
                }
                field("NC DISP Bin Code"; Rec."NC DISP Bin Code")
                {
                    ApplicationArea = All;
                }
                field("NC DMGE Bin Code"; Rec."NC DMGE Bin Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
