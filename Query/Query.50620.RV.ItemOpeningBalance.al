query 50620 "RV Item Opening Balance"
{
    Caption = 'Item Opening Balance';
    QueryType = Normal;

    elements
    {
        dataitem(Item; Item)
        {
            column(ItemNo; "No.")
            {
            }
            filter(ItemNoFilter; "No.")
            {
            }
            filter(ItemType; Type)
            {
            }
            filter(InventoryPostingGroup; "Inventory Posting Group")
            {
            }
            dataitem(ValueEntry; "Value Entry")
            {
                DataItemLink = "Item No." = Item."No.";
                SqlJoinType = InnerJoin;

                column(Site; "Global Dimension 1 Code")
                {
                }
                column(SourceNo; "Source No.")
                {
                }
                column(InvoicedQuantity; "Invoiced Quantity")
                {
                    Method = Sum;
                }
                column(ItemLedgerEntryQuantity; "Item Ledger Entry Quantity")
                {
                    Method = Sum;
                }
                filter(InvoicedQuantityFilter; "Invoiced Quantity")
                {
                }
                filter(PostingDate; "Posting Date")
                {
                }
                filter(DocumentTypeFilter; "Document Type")
                {
                }
                filter(ItemLedgerEntryType; "Item Ledger Entry Type")
                {
                }
                filter(ReasonCode; "Reason Code")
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
