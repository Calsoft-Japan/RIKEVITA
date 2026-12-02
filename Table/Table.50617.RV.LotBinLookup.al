/// <summary>
/// Table RV Lot Bin Lookup (ID 50617)
/// FDD006 2026/03/31: New. (Stephen)
/// </summary>
table 50617 "RV Lot Bin Lookup"
{
    Caption = 'Lot Bin Lookup';
    TableType = Temporary;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(3; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
        }
        field(4; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(5; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(6; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Total Requested Quantity"; Decimal)
        {
            Caption = 'Total Requested Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Current Pending Quantity"; Decimal)
        {
            Caption = 'Current Pending Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(9; "Total Available Quantity"; Decimal)
        {
            Caption = 'Total Available Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Whse. Entry No."; Integer)
        {
            Caption = 'Whse. Entry No.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Sorting; "Expiration Date", "Lot No.", "Bin Code")
        {
        }
        key(Allocation; "Lot No.", "Whse. Entry No.")
        {
        }
    }
}
