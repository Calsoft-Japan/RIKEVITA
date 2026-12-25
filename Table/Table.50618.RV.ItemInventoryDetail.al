table 50618 "RV Item Inventory Detail"
{
    Caption = 'Item Inventory Detail';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Item Inventory Batch Name"; Code[50])
        {
            Caption = 'Item Inventory Batch Name';
            TableRelation = "RV Item Inventory Batch".Name where("Template Type" = field("Template Type"));
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(4; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(5; "Resource Category"; Code[50])
        {
            Caption = 'Resource Category';
        }
        field(6; Site; Code[20])
        {
            Caption = 'Site';
        }
        // field(7; Division; Code[50])
        // {
        //     Caption = 'Division';
        // }
        // field(8; "Resource Type"; Code[50])
        // {
        //     Caption = 'Resource Type';
        // }
        // field(9; "Resource Group"; Code[50])
        // {
        //     Caption = 'Resource Group';
        // }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(11; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(12; "Standard Cost"; Decimal)
        {
            Caption = 'Standard Cost';
            DecimalPlaces = 0 : 8;
        }
        field(13; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            TableRelation = "Unit of Measure".Code;
        }
        field(14; Capacity; Decimal)
        {
            Caption = 'Capacity';
            DecimalPlaces = 0 : 5;
        }
        field(15; "Capacity Unit of Measure"; Code[10])
        {
            Caption = 'Capacity Unit of Measure';
            TableRelation = "Unit of Measure".Code;
        }
        field(16; "Template Type"; Code[10])
        {
            Caption = 'Template Type';
        }
        field(101; "Opening Balance Quantity"; Decimal)
        {
            Caption = 'Opening Balance Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Opening Balance Amount"; Decimal)
        {
            Caption = 'Opening Balance Amount';
            AutoFormatType = 1;
        }
        field(103; "PO/Production Quantity"; Decimal)
        {
            Caption = 'PO/Production Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(104; "PO/Production Amount"; Decimal)
        {
            Caption = 'PO/Production Amount';
            AutoFormatType = 1;
        }
        field(105; "Return Outward Quantity"; Decimal)
        {
            Caption = 'Return Outward Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(106; "Return Outward Amount"; Decimal)
        {
            Caption = 'Return Outward Amount';
            AutoFormatType = 1;
        }
        field(107; "Sample/Dispose Quantity"; Decimal)
        {
            Caption = 'Sample/Dispose Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(108; "Sample/Dispose Amount"; Decimal)
        {
            Caption = 'Sample/Dispose Amount';
            AutoFormatType = 1;
        }
        field(109; "Consumption Quantity"; Decimal)
        {
            Caption = 'Consumption Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(110; "Consumption Amount"; Decimal)
        {
            Caption = 'Consumption Amount';
            AutoFormatType = 1;
        }
        field(111; "Waste/Scrap Quantity"; Decimal)
        {
            Caption = 'Waste/Scrap Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(112; "Waste/Scrap Amount"; Decimal)
        {
            Caption = 'Waste/Scrap Amount';
            AutoFormatType = 1;
        }
        field(113; "Transfer Quantity"; Decimal)
        {
            Caption = 'Transfer Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(114; "Transfer Amount"; Decimal)
        {
            Caption = 'Transfer Amount';
            AutoFormatType = 1;
        }
        field(115; "Variance Quantity"; Decimal)
        {
            Caption = 'Variance Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(116; "Variance Amount"; Decimal)
        {
            Caption = 'Variance Amount';
            AutoFormatType = 1;
        }
        field(117; "Closing Balance Quantity"; Decimal)
        {
            Caption = 'Closing Balance Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(118; "Closing Balance Amount"; Decimal)
        {
            Caption = 'Closing Balance Amount';
            AutoFormatType = 1;
        }
        field(119; "Output Quantity"; Decimal)
        {
            Caption = 'Output Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(120; "Output Amount"; Decimal)
        {
            Caption = 'Output Amount';
            AutoFormatType = 1;
        }
        field(121; "Purchase Quantity"; Decimal)
        {
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(122; "Purchase Amount"; Decimal)
        {
            Caption = 'Purchase Amount';
            AutoFormatType = 1;
        }
        field(123; "Return Quantity"; Decimal)
        {
            Caption = 'Return Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(124; "Return Amount"; Decimal)
        {
            Caption = 'Return Amount';
            AutoFormatType = 1;
        }
        field(125; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(126; "Sales Amount"; Decimal)
        {
            Caption = 'Sales Amount';
            AutoFormatType = 1;
        }
        field(127; "Recycle Quantity"; Decimal)
        {
            Caption = 'Recycle Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(128; "Recycle Amount"; Decimal)
        {
            Caption = 'Recycle Amount';
            AutoFormatType = 1;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemPeriod; "Item No.", "Starting Date", "Ending Date", Site)
        {
        }
        key(ItemInventoryBatch; "Item Inventory Batch Name", "Template Type")
        {
        }
    }
}
