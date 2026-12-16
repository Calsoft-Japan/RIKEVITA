page 50112 "Item Description Mapping List"
{
    ApplicationArea = All;
    Caption = 'Item Description Mapping List';
    PageType = List;
    SourceTable = "Item Description Mapping";
    UsageCategory = lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Category"; Rec."Category")
                {
                    ToolTip = 'Specifies the value of the Category field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No field.', Comment = '%';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.', Comment = '%';
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ToolTip = 'Specifies the value of the Ship-to Code field.', Comment = '%';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the value of the Item Description field.', Comment = '%';
                }
                field("Item Description 2"; Rec."Item Description 2")
                {
                    ToolTip = 'Specifies the value of the Item Description 2 field.', Comment = '%';
                }

            }
        }
    }
}
