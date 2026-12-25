table 50619 "RV Item Inventory Batch"
{
    Caption = 'Item Inventory Batch';
    DataCaptionFields = Name, Description;
    DataClassification = CustomerContent;

    fields
    {
        field(1; Name; Code[50])
        {
            Caption = 'Name';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(4; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(5; "Shortcut Dimension 1 Code"; Text[250])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                         Blocked = const(false));
        }
        field(6; "Item Filter"; Text[250])
        {
            Caption = 'Item Filter';
        }
        field(7; "Inventory Posting Group"; Enum "RV Invt. Posting Group Filter")
        {
            Caption = 'Inventory Posting Group';
        }
        field(8; "Template Type"; Code[10])
        {
            Caption = 'Template Type';
        }
    }

    keys
    {
        key(PK; Name, "Template Type")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        Rec.TestField(Name);
    end;

    trigger OnModify()
    begin
        Rec.TestField(Name);
    end;

    trigger OnDelete()
    var
        ItemInventoryDetail: Record "RV Item Inventory Detail";
    begin
        ItemInventoryDetail.SetRange("Item Inventory Batch Name", Rec.Name);
        ItemInventoryDetail.SetRange("Template Type", Rec."Template Type");
        if ItemInventoryDetail.IsEmpty() then
            exit;

        if GuiAllowed() then
            if not Confirm(DeleteBatchWithDetailsQst, false, Rec.Name) then
                Error(DeleteBatchCanceledErr, Rec.Name);

        ItemInventoryDetail.DeleteAll();
    end;

    trigger OnRename()
    begin
        Rec.TestField(Name);
        CheckForDetails(xRec.Name, xRec."Template Type");
    end;

    procedure SetInventoryPostingGroupFilter(var Item: Record Item)
    begin
        case "Inventory Posting Group" of
            "Inventory Posting Group"::" ":
                Item.SetFilter("Inventory Posting Group", 'FP*|WIP|SUB-RM|RM');
            "Inventory Posting Group"::FP:
                Item.SetFilter("Inventory Posting Group", 'FP*');
            "Inventory Posting Group"::WP:
                Item.SetRange("Inventory Posting Group", 'WIP');
            "Inventory Posting Group"::RP:
                Item.SetRange("Inventory Posting Group", 'SUB-RM');
            "Inventory Posting Group"::RM:
                Item.SetRange("Inventory Posting Group", 'RM');
            else
                Error(UnsupportedInventoryPostingGroupErr, "Inventory Posting Group");
        end;
    end;

    local procedure CheckForDetails(ResultsSetName: Code[50]; TemplateType: Code[10])
    var
        ItemInventoryDetail: Record "RV Item Inventory Detail";
    begin
        ItemInventoryDetail.SetRange("Item Inventory Batch Name", ResultsSetName);
        ItemInventoryDetail.SetRange("Template Type", TemplateType);
        if not ItemInventoryDetail.IsEmpty() then
            Error(DetailsExistErr, ResultsSetName);
    end;

    var
        DeleteBatchWithDetailsQst: Label 'Delete Item Inventory Batch %1 and all of its collected details?', Comment = '%1 = item inventory batch name';
        DeleteBatchCanceledErr: Label 'Deletion of Item Inventory Batch %1 was canceled.', Comment = '%1 = item inventory batch name';
        DetailsExistErr: Label 'Item Inventory Batch %1 cannot be renamed because item inventory details exist.', Comment = '%1 = item inventory batch name';
        UnsupportedInventoryPostingGroupErr: Label 'Inventory posting group %1 is not supported.', Comment = '%1 = inventory posting group';
}
