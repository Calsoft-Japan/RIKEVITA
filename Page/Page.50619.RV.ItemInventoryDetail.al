page 50619 "RV Item Inventory Detail"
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
                    ToolTip = 'Specifies the value of the Standard Cost field.';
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
                    ToolTip = 'Specifies the invoiced quantity posted before the starting date for the item and site.';
                }
                field("Opening Balance Amount"; Rec."Opening Balance Amount")
                {
                    ToolTip = 'Specifies the opening balance quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Output Quantity"; Rec."Output Quantity")
                {
                    ToolTip = 'Specifies the invoiced quantity of production and assembly output posted during the batch period for the item and site.';
                }
                field("Output Amount"; Rec."Output Amount")
                {
                    ToolTip = 'Specifies the output quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ToolTip = 'Specifies the positive invoiced quantity of purchases posted during the batch period for the item and site.';
                }
                field("Purchase Amount"; Rec."Purchase Amount")
                {
                    ToolTip = 'Specifies the purchase quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the net quantity from sales shipments and sales invoices posted during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Sales Amount"; Rec."Sales Amount")
                {
                    ToolTip = 'Specifies the sales quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Return Quantity"; Rec."Return Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of sales returns and purchase returns posted during the batch period for the item and site.';
                }
                field("Return Amount"; Rec."Return Amount")
                {
                    ToolTip = 'Specifies the return quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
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
                    ToolTip = 'Specifies the sample and disposal quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Consumption Quantity"; Rec."Consumption Quantity")
                {
                    ToolTip = 'Specifies the net production and assembly consumption quantity, excluding recycle, during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Consumption Amount"; Rec."Consumption Amount")
                {
                    ToolTip = 'Specifies the consumption quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Recycle Quantity"; Rec."Recycle Quantity")
                {
                    ToolTip = 'Specifies the consumption quantity where the item number matches the source number during the batch period for the item and site.';
                }
                field("Recycle Amount"; Rec."Recycle Amount")
                {
                    ToolTip = 'Specifies the recycle quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Waste/Scrap Quantity"; Rec."Waste/Scrap Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of adjustments with a Waste Scrap reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Waste/Scrap Amount"; Rec."Waste/Scrap Amount")
                {
                    ToolTip = 'Specifies the waste and scrap quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Transfer Quantity"; Rec."Transfer Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of transfers with a Transfer Site reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Transfer Amount"; Rec."Transfer Amount")
                {
                    ToolTip = 'Specifies the transfer quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Variance Quantity"; Rec."Variance Quantity")
                {
                    ToolTip = 'Specifies the net invoiced quantity of adjustments with a Variance reason code during the batch period for the item and site. Quantities retain their posted sign.';
                }
                field("Variance Amount"; Rec."Variance Amount")
                {
                    ToolTip = 'Specifies the variance quantity multiplied by the standard cost for the period effective on the ending date. The standard cost is zero if no cost details exist.';
                }
                field("Closing Balance Quantity"; Rec."Closing Balance Quantity")
                {
                    ToolTip = 'Specifies the cumulative item ledger entry quantity from value entries posted through the ending date, inclusive, for the item and site.';
                }
                field("Closing Balance Amount"; Rec."Closing Balance Amount")
                {
                    ToolTip = 'Specifies the closing balance quantity multiplied by the batch standard cost, rounded using the general ledger amount rounding precision.';
                }
            }
        }
    }
}
