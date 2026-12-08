/// <summary>
/// Table RV_ISO Certificate Code (ID 50102).
/// FDD013 2026/03/19: New (Liuyang)
/// </summary>
table 50102 "RV ISO Certificate Code"
{
    Caption = 'RV ISO Certificate Code';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Item Required"; Boolean)
        {
            Caption = 'Item Required';
        }
        field(4; "Notification Required"; Boolean)
        {
            Caption = 'Notification Required';
        }
        field(5; "Notification Calculation"; DateFormula)
        {
            Caption = 'Notification Calculation';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
