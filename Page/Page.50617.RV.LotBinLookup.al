/// <summary>
/// Page RV Lot Bin Lookup (ID 50617)
/// Lot No. lookup with Bin Code for the Prod. Result Journal.
/// </summary>
page 50617 "RV Lot Bin Lookup"
{
    Caption = 'Lot No. List';
    PageType = List;
    SourceTable = "RV Lot Bin Lookup";
    SourceTableTemporary = true;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot number.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bin that contains the lot.';
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the warehouse quantity of the lot in the bin, in the base unit of measure. Reservations and other pending demand are not deducted.';
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expiration date of the lot.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the lot in this bin, in the base unit of measure.';
                }
                field("Total Requested Quantity"; Rec."Total Requested Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the part of the lot''s requested quantity that is allocated to this bin. The lot total is allocated to bins in warehouse entry order, up to each bin''s quantity.';
                }
                field("Current Pending Quantity"; Rec."Current Pending Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the part of the lot''s pending quantity in the current session that is allocated to this bin. The lot total is allocated to bins in warehouse entry order.';
                }
                field("Total Available Quantity"; Rec."Total Available Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the available quantity of the lot in this bin: Total Quantity minus Total Requested Quantity minus Current Pending Quantity.';
                }
                field("Bin Content"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    Caption = 'Bin Content';
                    DrillDown = true;
                    ToolTip = 'Specifies the warehouse quantity of the lot in this bin, in the base unit of measure. Select the value to view the bin content.';

                    trigger OnDrillDown()
                    var
                        BinContent: Record "Bin Content";
                    begin
                        BinContent.SetRange("Location Code", LocationCode);
                        BinContent.SetRange("Bin Code", Rec."Bin Code");
                        BinContent.SetRange("Item No.", ItemNo);
                        BinContent.SetRange("Variant Code", VariantCode);
                        BinContent.SetRange("Lot No. Filter", Rec."Lot No.");
                        Page.RunModal(Page::"Bin Content", BinContent);
                    end;
                }
            }
        }
    }

    procedure SetEntries(var TempLotBinLookup: Record "RV Lot Bin Lookup" temporary; NewItemNo: Code[20]; NewVariantCode: Code[10]; NewLocationCode: Code[10])
    begin
        Rec.Copy(TempLotBinLookup, true);
        ItemNo := NewItemNo;
        VariantCode := NewVariantCode;
        LocationCode := NewLocationCode;
    end;

    var
        ItemNo: Code[20];
        VariantCode: Code[10];
        LocationCode: Code[10];
}
