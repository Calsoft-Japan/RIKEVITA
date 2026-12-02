/// <summary>
/// Table RV Item Location Routing Bin (ID 50616)
/// FDD006 2026/03/31: New. (Stephen)
/// </summary>
table 50616 "RV Item Location Routing Bin"
{
    Caption = 'Item Location Routing Bin';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item."No.";
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            NotBlank = true;
            trigger OnValidate()
            begin
                if "Location Code" <> xRec."Location Code" then
                    "Bin Code" := '';
            end;
        }
        field(3; "Routing No."; Code[20])
        {
            Caption = 'Routing No.';
            TableRelation = "Routing Header"."No.";
            NotBlank = true;
        }
        field(4; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
            NotBlank = true;
        }
    }

    keys
    {
        key(PK; "Item No.", "Location Code", "Routing No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        rec.TestField("Bin Code");
    end;

    trigger OnModify()
    begin
        rec.TestField("Bin Code");
    end;
}
