table 50112 "Item Description Mapping"
{
    Caption = 'Item Description Mapping';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Category"; Enum "Category")
        {
            Caption = 'Category';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(3; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer."No.";
            trigger OnValidate()
            begin
                if rec."Sell-to Customer No." <> xrec."Sell-to Customer No." then begin
                    "Ship-to Code" := '';
                    "Item Description" := '';
                    "Item Description 2" := '';
                end;
            end;
        }
        field(4; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
            trigger OnValidate()
            begin
                if rec."Ship-to Code" <> xrec."Ship-to Code" then begin
                    "Item Description" := '';
                    "Item Description 2" := '';
                end;
            end;
        }
        field(5; "Item Description"; Text[200])
        {
            Caption = 'Item Description';
        }
        field(6; "Item Description 2"; Text[200])
        {
            Caption = 'Item Description 2';
        }
    }
    keys
    {
        key(PK; "Category", "Item No.", "Sell-to Customer No.", "Ship-to Code")
        {
            Clustered = true;
        }
    }
}
