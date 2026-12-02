/// <summary>
/// Query RV Lot Bin Quantity (ID 50619)
/// Warehouse Entry quantity summarized by Lot No. and Bin Code.
/// </summary>
query 50619 "RV Lot Bin Quantity"
{
    Caption = 'Lot Bin Quantity';
    QueryType = Normal;
    OrderBy = ascending(LotNo, BinCode);

    elements
    {
        dataitem(WarehouseEntry; "Warehouse Entry")
        {
            filter(ItemNo; "Item No.")
            {
            }
            filter(VariantCode; "Variant Code")
            {
            }
            filter(LocationCode; "Location Code")
            {
            }
            column(LotNo; "Lot No.")
            {
            }
            column(BinCode; "Bin Code")
            {
            }
            column(QuantityBase; "Qty. (Base)")
            {
                Method = Sum;
            }
            column(MinEntryNo; "Entry No.")
            {
                Method = Min;
            }
        }
    }
}
