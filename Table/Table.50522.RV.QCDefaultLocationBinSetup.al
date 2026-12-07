/// <summary>
/// Table RV QC Default LocationBinSetup (ID 50522)
/// FDD039 2026/11/22: New. (Mike)
/// </summary>
table 50522 "RV QC Inspect Stock Bin"
{
    Caption = 'QC Inspect Stock Bin Relation';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(2; "QC Inspect Bin Code"; Code[20])
        {
            Caption = 'QC Inspect Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
        }
        field(3; "Stock Storage Bin Code"; Code[20])
        {
            Caption = 'Stock Storage Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
        }
        field(4; "NC Location Code"; Code[10])
        {
            Caption = 'NC Location Code';
            TableRelation = Location;
        }
        field(5; "NC Bin Code"; Code[20])
        {
            Caption = 'NC Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("NC Location Code"));
        }
        field(6; "NC DISP Bin Code"; Code[20])
        {
            Caption = 'NC DISP Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("NC Location Code"));
        }
        field(7; "NC DMGE Bin Code"; Code[20])
        {
            Caption = 'NC DMGE Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("NC Location Code"));
        }
    }
    keys
    {
        key(PK; "Location Code", "QC Inspect Bin Code")
        {
            Clustered = true;
        }
    }
}