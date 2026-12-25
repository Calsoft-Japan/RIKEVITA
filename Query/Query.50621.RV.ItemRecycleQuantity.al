query 50621 "RV Item Recycle Quantity"
{
    Caption = 'Item Recycle Quantity';
    QueryType = Normal;

    elements
    {
        dataitem(Item; Item)
        {
            DataItemTableFilter = Type = const(Inventory);

            column(ItemNo; "No.")
            {
            }
            filter(ItemNoFilter; "No.")
            {
            }
            filter(InventoryPostingGroup; "Inventory Posting Group")
            {
            }
            dataitem(ValueEntry; "Value Entry")
            {
                // Recycle is consumption of an item into an order whose source item is the same item.
                DataItemLink = "Item No." = Item."No.", "Source No." = Item."No.";
                DataItemTableFilter = "Item Ledger Entry Type" = filter(Consumption | "Assembly Consumption"), "Invoiced Quantity" = filter(<> 0);
                SqlJoinType = InnerJoin;

                column(Site; "Global Dimension 1 Code")
                {
                }
                column(ItemLedgerEntryQuantity; "Item Ledger Entry Quantity")
                {
                    Method = Sum;
                }
                filter(PostingDate; "Posting Date")
                {
                }
                dataitem(DimensionValue; "Dimension Value")
                {
                    DataItemLink = Code = ValueEntry."Global Dimension 1 Code";
                    SqlJoinType = InnerJoin;

                    filter(DimensionCode; "Dimension Code")
                    {
                    }
                }
            }
        }
    }
}
