table 50106 "RV Batch Template"
{
    Caption = 'RV Batch Template';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Name; Code[20])
        {
            Caption = 'Name';
        }
        field(2; Description; Text[150])
        {
            Caption = 'Description';
        }
        field(3; "Journal Type"; Enum "RV Batch Template Type")
        {
            Caption = 'Journal Type';
            NotBlank = true;

            /* trigger OnValidate()
            begin
                Clear(JnlTemplateName);
                ItemJnlTemplate.Reset();

                if "Journal Type" = "RV Batch Template Type"::Item then
                    ItemJnlTemplate.SetRange(Type, ItemJnlTemplate.Type::Item)
                else if "Journal Type" = "RV Batch Template Type"::Transfer then
                    ItemJnlTemplate.SetRange(Type, ItemJnlTemplate.Type::Transfer);

                if not ItemJnlTemplate.FindFirst() then
                    Error('Item Journal Template %1 was not found.', Format("Journal Type"));

                JnlTemplateName := ItemJnlTemplate.Name;
            end; */

        }
        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";

            /* trigger OnValidate()
            begin
                if "No. Series" <> '' then begin
                    ItemJnlTemplate.Get(JnlTemplateName);
                    if ItemJnlTemplate.Recurring then
                        Error(
                          Text000,
                          FieldCaption("Posting No. Series"));
                    if "No. Series" = "Posting No. Series" then
                        Validate("Posting No. Series", '');
                end;
            end; */
        }
        field(5; "Posting No. Series"; Code[20])
        {
            Caption = 'Posting No. Series';
            TableRelation = "No. Series";

            /* trigger OnValidate()
            begin
                if ("Posting No. Series" = "No. Series") and ("Posting No. Series" <> '') then
                    FieldError("Posting No. Series", StrSubstNo(Text001, "Posting No. Series"));

                ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
                ItemJnlLine.SetRange("Journal Batch Name", Name);
                ItemJnlLine.ModifyAll("Posting No. Series", "Posting No. Series");
                Modify();
            end; */
        }
        field(6; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";

            /* trigger OnValidate()
            begin
                if "Reason Code" <> xRec."Reason Code" then begin
                    ItemJnlLine.SetRange("Journal Template Name", JnlTemplateName);
                    ItemJnlLine.SetRange("Journal Batch Name", Name);
                    ItemJnlLine.ModifyAll("Reason Code", "Reason Code");
                    Modify();
                end;
            end; */
        }
        field(7; "Item Tracking on Lines"; Boolean)
        {
            Caption = 'Item Tracking on Lines';
        }

    }
    keys
    {
        key(PK; Name)
        {
            Clustered = true;
        }
    }


    var
        ItemJnlTemplate: Record "Item Journal Template";
        ItemJnlLine: Record "Item Journal Line";
        JnlTemplateName: Code[10];
        Text000: Label 'Only the %1 field can be filled in on recurring journals.';
        Text001: Label 'must not be %1';
}
