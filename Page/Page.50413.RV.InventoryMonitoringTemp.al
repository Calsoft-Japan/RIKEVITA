page 50413 "RV Inventory Monitoring Temp"
{
    ApplicationArea = All;
    Caption = 'Inventory Monitoring';
    PageType = Card;
    UsageCategory = tasks;
    Permissions = tabledata "Warehouse Entry" = m;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Inventory Valuation Date"; InventoryValuationDate)
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
                field("Location Filter"; LocationFilter)
                {
                    ToolTip = 'Specifies the value of the Location Filter field.', Comment = '%';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList: Page "Location List";
                    begin
                        Clear(LocationList);
                        LocationList.LookupMode(true);
                        if LocationList.RunModal() = Action::LookupOK then begin
                            Text := LocationList.GetSelectionFilter();
                            exit(true);
                        end else
                            exit(false);
                    end;

                }
                field("Shortcut Dimension 1 Code"; ShortcutDimension1Code)
                {
                    CaptionClass = '1,2,1';
                    ToolTip = 'Specifies the value of the Site field.', Comment = '%';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));
                }
                field("Shortcut Dimension 2 Code"; ShortcutDimension2Code)
                {
                    CaptionClass = '1,2,2';
                    ToolTip = 'Specifies the value of the Inventory Owner Code field.', Comment = '%';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));
                }
                /*
                field("Stock Status"; Rec."Stock Status")
                {
                    ToolTip = 'Specifies the value of the Stock Status field.', Comment = '%';
                }*/

                field("Item Filter"; ItemFilter)
                {
                    caption = 'Item Filter';
                    ToolTip = 'Specifies the value of the Item Filter field.', Comment = '%';
                    applicationarea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        Clear(ItemList);
                        ItemList.LookupMode(true);
                        if ItemList.RunModal() = Action::LookupOK then begin
                            Text := ItemList.GetSelectionFilter();
                            exit(true);
                        end else
                            exit(false);
                    end;
                }
            }
            Part(DeliverySchedulingLines; "RV.Stock Balance Lines Temp")
            {
                ApplicationArea = All;
                Caption = 'Stock Lines';
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Collect Data")
            {
                Caption = 'Collect Data';
                ApplicationArea = All;
                Image = InventoryCalculation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = false;
                trigger OnAction()
                begin
                    CurrPage.DeliverySchedulingLines.Page.SetHeaderFilter(
                      InventoryValuationDate, ItemFilter, LocationFilter, ShortcutDimension1Code, ShortcutDimension2Code);
                    CurrPage.DeliverySchedulingLines.Page.CollectData();
                    CurrPage.Update(false);
                end;
            }

            action("InvAdj")
            {
                Caption = 'Create Item Journal';
                ApplicationArea = All;
                Image = InventoryJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = false;
                trigger OnAction()
                var
                    SelectedLine: Record "RV.Available Invy. Line" Temporary;
                    RVSetup: Record "RV RIKEVITA Setup";
                    RVBatchTemplates: Page "RV Batch Templates";
                begin
                    RVSetup.Get();
                    if RVSetup."Auto Batch Nos." = '' then
                        Error('Please setup Auto Batch Nos. in the RIKEVITA Setup page to use this function.');

                    CurrPage.DeliverySchedulingLines.Page.SetTempSelectionFilter(SelectedLine);
                    if SelectedLine.FindSet() then begin
                        repeat
                            if SelectedLine."Base Unit Invy. Qty." < 0 then
                                Error('Negative quantity is not allowed. Please check the selected lines.');
                        until SelectedLine.Next() = 0;
                        SelectedLine.FindSet();

                        RVBatchTemplates.LookupMode(true);
                        RVBatchTemplates.SetFilter(SelectedLine, "RV Batch Template Type"::Item);
                        if RVBatchTemplates.RunModal() = Action::LookupOK then
                            RVBatchTemplates.CreateJournals(SelectedLine, "RV Batch Template Type"::Item)
                        else
                            exit;
                    end else
                        Error('Please select at least one line to adjust.');
                end;
            }

            action("InvReclass")
            {
                Caption = 'Create Item Reclass Journal';
                ApplicationArea = All;
                Image = ChangeBatch;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = false;
                trigger OnAction()
                var
                    SelectedLine: Record "RV.Available Invy. Line" Temporary;
                    RVSetup: Record "RV RIKEVITA Setup";
                    RVBatchTemplates: Page "RV Batch Templates";
                begin
                    RVSetup.Get();
                    if RVSetup."Auto Batch Nos." = '' then
                        Error('Please setup Auto Batch Nos. in the RIKEVITA Setup page to use this function.');

                    CurrPage.DeliverySchedulingLines.Page.SetTempSelectionFilter(SelectedLine);
                    if SelectedLine.FindSet() then begin
                        repeat
                            if SelectedLine."Base Unit Invy. Qty." < 0 then
                                Error('Negative quantity is not allowed. Please check the selected lines.');
                        until SelectedLine.Next() = 0;
                        SelectedLine.FindSet();

                        RVBatchTemplates.LookupMode(true);
                        RVBatchTemplates.SetFilter(SelectedLine, "RV Batch Template Type"::Transfer);
                        if RVBatchTemplates.RunModal() = Action::LookupOK then
                            RVBatchTemplates.CreateJournals(SelectedLine, "RV Batch Template Type"::Transfer)
                        else
                            exit;
                    end else
                        Error('Please select at least one line to adjust.');
                end;
            }
        }
    }
    var
        InventoryValuationDate: Date;
        ItemFilter: Text;
        LocationFilter: Text;
        ShortcutDimension1Code: Text;
        ShortcutDimension2Code: Text;


}