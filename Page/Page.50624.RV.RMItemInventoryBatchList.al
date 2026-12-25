page 50624 "RV RM Item Invy. Batch List"
{
    ApplicationArea = All;
    Caption = 'RM Inventory Valuation';
    PageType = List;
    SourceTable = "RV Item Inventory Batch";
    SourceTableView = where("Template Type" = const('RM'));
    // CardPageId = "RV Item Inventory Batch";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the name of the item inventory batch.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the item inventory batch.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the starting date of the item inventory batch.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the ending date of the item inventory batch.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the shortcut dimension 1 filter for the item inventory batch.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ToolTip = 'Specifies the inventory posting group used to filter items for the batch.';
                }
                field("Item Filter"; Rec."Item Filter")
                {
                    ToolTip = 'Specifies the item filter for the item inventory batch.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item: Record Item;
                        ItemList: Page "Item List";
                    begin
                        Rec.SetInventoryPostingGroupFilter(Item);
                        ItemList.SetTableView(Item);
                        ItemList.LookupMode(true);
                        if ItemList.RunModal() = Action::LookupOK then begin
                            Text := ItemList.GetSelectionFilter();
                            exit(true);
                        end;
                        exit(false);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenItemInventoryBatch)
            {
                ApplicationArea = All;
                Caption = 'Open Item Inventory Batch';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Opens the item inventory batch for the selected line.';

                trigger OnAction()
                begin
                    CurrPage.SaveRecord();
                    Rec.TestField(Name);
                    Page.Run(Page::"RV RM Item Inventory Batch", Rec);
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Template Type" := 'RM';
    end;
}
