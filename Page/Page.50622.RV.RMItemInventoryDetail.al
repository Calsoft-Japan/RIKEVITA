page 50622 "RV RM Item Inventory Detail"
{
    ApplicationArea = All;
    Caption = 'Inventory Valuation Detail';
    PageType = ListPart;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = true;
    SourceTable = "RV Item Inventory Detail";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                // field(Division; Rec.Division)
                // {
                //     ToolTip = 'Specifies the value of the Division field.';
                // }
                // field("Resource Type"; Rec."Resource Type")
                // {
                //     ToolTip = 'Specifies the value of the Resource Type field.';
                // }
                // field("Resource Group"; Rec."Resource Group")
                // {
                //     ToolTip = 'Specifies the value of the Resource Group field.';
                // }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field(Site; Rec.Site)
                {
                    ToolTip = 'Specifies the global dimension 1 site for the inventory quantities and amounts.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ToolTip = 'Specifies the standard cost of the item from the latest standard cost period, by period code, that covers the entire batch period. The value is the sum of the cost elements on the standard cost element details for that period and item, and is zero if no such period or cost details exist.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Base Unit of Measure field.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ToolTip = 'Specifies the value of the Capacity field.';
                    visible = false;
                }
                field("Capacity Unit of Measure"; Rec."Capacity Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Capacity Unit of Measure field.';
                    visible = false;
                }
                field("Opening Balance Quantity"; Rec."Opening Balance Quantity")
                {
                    ToolTip = 'Specifies the item ledger entry quantity from value entries posted before the starting date for the item and site.';
                }
                field("Opening Balance Amount"; Rec."Opening Balance Amount")
                {
                    ToolTip = 'Specifies the opening balance quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                /*field("Output Quantity"; Rec."Output Quantity")
                {
                    ToolTip = 'Specifies the quantity of production and assembly output posted during the batch period for the item and site. For items in the FP or WIP inventory posting group in RIKEVITA Setup, it also includes the invoiced quantity of positive and negative adjustments that have no reason code or a reason code with a blank reason code type.';
                }
                field("Output Amount"; Rec."Output Amount")
                {
                    ToolTip = 'Specifies the output quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }*/
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ToolTip = 'Specifies the quantity from purchase receipts and purchase invoices posted during the batch period for the item and site. For items that are not in the FP or WIP inventory posting group in RIKEVITA Setup, it also includes the invoiced quantity of positive and negative adjustments that have no reason code or a reason code with a blank reason code type. Quantities retain their posted sign.';
                }
                field("Purchase Amount"; Rec."Purchase Amount")
                {
                    ToolTip = 'Specifies the purchase quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                /*field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the net quantity from sales shipments and sales invoices posted during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Sales Amount"; Rec."Sales Amount")
                {
                    ToolTip = 'Specifies the sales quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }*/
                field("Return Quantity"; Rec."Return Quantity")
                {
                    ToolTip = 'Specifies the net quantity from sales return receipts, sales credit memos, purchase return shipments, and purchase credit memos posted during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Return Amount"; Rec."Return Amount")
                {
                    ToolTip = 'Specifies the return quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                field("Return Outward Quantity"; Rec."Return Outward Quantity")
                {
                    ToolTip = 'Specifies the value of the Return Outward Quantity field.';
                    Visible = false;
                }
                field("Return Outward Amount"; Rec."Return Outward Amount")
                {
                    ToolTip = 'Specifies the value of the Return Outward Amount field.';
                    Visible = false;
                }
                field("Sample/Dispose Quantity"; Rec."Sample/Dispose Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of adjustments with a Sample Dispose reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Sample/Dispose Amount"; Rec."Sample/Dispose Amount")
                {
                    ToolTip = 'Specifies the sample and disposal quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                field("Consumption Quantity"; Rec."Consumption Quantity")
                {
                    ToolTip = 'Specifies the net production and assembly consumption quantity, excluding recycle, during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Consumption Amount"; Rec."Consumption Amount")
                {
                    ToolTip = 'Specifies the consumption quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                /*field("Recycle Quantity"; Rec."Recycle Quantity")
                {
                    ToolTip = 'Specifies the consumption quantity where the item number matches the source number during the batch period for the item and site.';
                }
                field("Recycle Amount"; Rec."Recycle Amount")
                {
                    ToolTip = 'Specifies the recycle quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }*/
                field("Waste/Scrap Quantity"; Rec."Waste/Scrap Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of adjustments with a Waste Scrap reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Waste/Scrap Amount"; Rec."Waste/Scrap Amount")
                {
                    ToolTip = 'Specifies the waste and scrap quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                field("Transfer Quantity"; Rec."Transfer Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of transfers that have no reason code or a Transfer Site reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Transfer Amount"; Rec."Transfer Amount")
                {
                    ToolTip = 'Specifies the transfer quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                field("Variance Quantity"; Rec."Variance Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of adjustments with a Variance reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Variance Amount"; Rec."Variance Amount")
                {
                    ToolTip = 'Specifies the variance quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
                field("Closing Balance Quantity"; Rec."Closing Balance Quantity")
                {
                    ToolTip = 'Specifies the cumulative item ledger entry quantity from value entries posted through the ending date, inclusive, for the item and site.';
                }
                field("Closing Balance Amount"; Rec."Closing Balance Amount")
                {
                    ToolTip = 'Specifies the closing balance quantity multiplied by the standard cost, rounded to the general ledger amount rounding precision.';
                }
            }
        }
    }
}
