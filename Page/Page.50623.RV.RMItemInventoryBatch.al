page 50623 "RV RM Item Inventory Batch"
{
    ApplicationArea = All;
    Caption = 'RM Inventory Valuation';
    PageType = Card;
    SourceTable = "RV Item Inventory Batch";
    // UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            part(ItemInventoryDetails; "RV RM Item Inventory Detail")
            {
                ApplicationArea = All;
                Caption = 'Item Inventory Details';
                SubPageLink = "Item Inventory Batch Name" = field(Name), "Template Type" = field("Template Type");
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Collect Data")
            {
                ApplicationArea = All;
                Caption = 'Collect Data';
                Image = InventoryCalculation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = false;
                ToolTip = 'Deletes the current batch details and recreates one row for each item and site combination that has a nonzero quantity in at least one column. Combinations whose quantities are all zero are not created.';

                trigger OnAction()
                var
                    ItemInventoryDetail: Record "RV Item Inventory Detail";
                    GeneralLedgerSetup: Record "General Ledger Setup";
                    Item: Record Item;
                    StandardCostPeriod: Record "Standard Cost Element Period";
                    TempActivity: Record "RV Item Inventory Detail" temporary;
                    ReasonType: Enum "RV Reason Code Type";
                    StandardCost: Decimal;
                    CachedStandardCost: Decimal;
                    PreviousItemNo: Code[20];
                    TempEntryNo: Integer;
                    HasStandardCostPeriod: Boolean;
                begin
                    CurrPage.SaveRecord();
                    Rec.TestField(Name);
                    Rec.TestField("Starting Date");
                    Rec.TestField("Ending Date");
                    if Rec."Ending Date" < Rec."Starting Date" then
                        Error(InvalidDateRangeErr);

                    GeneralLedgerSetup.Get();
                    GeneralLedgerSetup.TestField("Global Dimension 1 Code");
                    GeneralLedgerSetup.TestField("Amount Rounding Precision");
                    StandardCostPeriod.SetFilter("Effective Start Date", '<=%1', Rec."Starting Date");
                    StandardCostPeriod.SetFilter("Effective End Date", '>=%1', Rec."Ending Date");
                    HasStandardCostPeriod := StandardCostPeriod.FindLast();
                    if not HasStandardCostPeriod then
                        if not Confirm(NoStandardCostPeriodQst, false, Rec."Starting Date", Rec."Ending Date") then
                            exit;

                    TempActivity.SetCurrentKey("Item No.", "Starting Date", "Ending Date", Site);
                    LoadOpeningBalances(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadOutputQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadPurchaseQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadSalesQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadReturnQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadReasonQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code", ReasonType::"Sample Dispose");
                    LoadConsumptionQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    LoadReasonQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code", ReasonType::"Waste Scrap");
                    LoadReasonQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code", ReasonType::"Transfer Site");
                    LoadReasonQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code", ReasonType::Variance);
                    LoadReasonQuantities(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code", ReasonType::Blank);
                    LoadClosingBalances(TempActivity, TempEntryNo, GeneralLedgerSetup."Global Dimension 1 Code");
                    ItemInventoryDetail.SetRange("Item Inventory Batch Name", Rec.Name);
                    ItemInventoryDetail.SetRange("Template Type", Rec."Template Type");
                    ItemInventoryDetail.DeleteAll();
                    RemoveZeroQuantityRows(TempActivity);
                    TempActivity.Reset();
                    TempActivity.SetCurrentKey("Item No.", "Starting Date", "Ending Date", Site);
                    if TempActivity.FindSet() then
                        repeat
                            if PreviousItemNo <> TempActivity."Item No." then begin
                                if not Item.Get(TempActivity."Item No.") then
                                    Error(ItemNotFoundErr, TempActivity."Item No.");
                                PreviousItemNo := Item."No.";
                                CachedStandardCost := GetStandardCost(Item."No.", StandardCostPeriod.Code, HasStandardCostPeriod);
                            end;
                            StandardCost := CachedStandardCost;
                            ItemInventoryDetail.Init();
                            ItemInventoryDetail."Entry No." := 0;
                            ItemInventoryDetail."Item Inventory Batch Name" := Rec.Name;
                            ItemInventoryDetail."Template Type" := Rec."Template Type";
                            ItemInventoryDetail."Starting Date" := Rec."Starting Date";
                            ItemInventoryDetail."Ending Date" := Rec."Ending Date";
                            ItemInventoryDetail."Resource Category" := Item."Item Category Code";
                            ItemInventoryDetail.Site := TempActivity.Site;
                            ItemInventoryDetail."Item No." := Item."No.";
                            ItemInventoryDetail."Item Description" := Item.Description;
                            ItemInventoryDetail."Base Unit of Measure" := Item."Base Unit of Measure";
                            ItemInventoryDetail."Standard Cost" := StandardCost;
                            ItemInventoryDetail."Opening Balance Quantity" := TempActivity."Opening Balance Quantity";
                            ItemInventoryDetail."Opening Balance Amount" :=
                                Round(TempActivity."Opening Balance Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Output Quantity" := TempActivity."Output Quantity";
                            ItemInventoryDetail."Output Amount" :=
                                Round(TempActivity."Output Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Purchase Quantity" := TempActivity."Purchase Quantity";
                            ItemInventoryDetail."Purchase Amount" :=
                                Round(TempActivity."Purchase Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Sales Quantity" := TempActivity."Sales Quantity";
                            ItemInventoryDetail."Sales Amount" :=
                                Round(TempActivity."Sales Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Return Quantity" := TempActivity."Return Quantity";
                            ItemInventoryDetail."Return Amount" :=
                                Round(TempActivity."Return Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Sample/Dispose Quantity" := TempActivity."Sample/Dispose Quantity";
                            ItemInventoryDetail."Sample/Dispose Amount" :=
                                Round(TempActivity."Sample/Dispose Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Consumption Quantity" := TempActivity."Consumption Quantity";
                            ItemInventoryDetail."Consumption Amount" :=
                                Round(TempActivity."Consumption Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Recycle Quantity" := TempActivity."Recycle Quantity";
                            ItemInventoryDetail."Recycle Amount" :=
                                Round(TempActivity."Recycle Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Waste/Scrap Quantity" := TempActivity."Waste/Scrap Quantity";
                            ItemInventoryDetail."Waste/Scrap Amount" :=
                                Round(TempActivity."Waste/Scrap Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Transfer Quantity" := TempActivity."Transfer Quantity";
                            ItemInventoryDetail."Transfer Amount" :=
                                Round(TempActivity."Transfer Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Variance Quantity" := TempActivity."Variance Quantity";
                            ItemInventoryDetail."Variance Amount" :=
                                Round(TempActivity."Variance Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail."Closing Balance Quantity" := TempActivity."Closing Balance Quantity";
                            ItemInventoryDetail."Closing Balance Amount" :=
                                Round(ItemInventoryDetail."Closing Balance Quantity" * StandardCost, GeneralLedgerSetup."Amount Rounding Precision");
                            ItemInventoryDetail.Insert();
                        until TempActivity.Next() = 0;
                    CurrPage.Update(false);
                end;
            }

            // action("Generate Test Data")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Generate Test Data';
            //     Image = CreateDocument;
            //     ToolTip = 'Creates test items and posts sample inventory activity in a Sandbox. The posted ledger entries cannot be removed by this process.';
            //     Visible = false;

            //     trigger OnAction()
            //     var
            //         ItemFilter: Text[250];
            //         SiteFilter: Text[250];
            //         TestDataSetup: Page "RV Item Inventory Test Setup";
            //     begin
            //         Rec.TestField(Name);
            //         Rec.TestField("Starting Date");
            //         Rec.TestField("Ending Date");
            //         TestDataSetup.SetBatchDates(Rec."Starting Date", Rec."Ending Date");
            //         if TestDataSetup.RunModal() <> Action::OK then
            //             exit;

            //         TestDataSetup.GetGeneratedFilters(ItemFilter, SiteFilter);
            //         Rec."Item Filter" := ItemFilter;
            //         Rec."Shortcut Dimension 1 Code" := SiteFilter;
            //         Rec.Modify(true);
            //         CurrPage.Update(false);
            //         Message(TestDataGeneratedMsg, ItemFilter, SiteFilter);
            //     end;
            // }

            // action("Update Test Inventory Group")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Update Test Inventory Group';
            //     Image = UpdateDescription;
            //     ToolTip = 'Updates the inventory posting group on matching RVPERF target test items in a Sandbox.';

            //     trigger OnAction()
            //     begin
            //         Report.RunModal(Report::"RV Update Test Inv Post Group", true, false);
            //     end;
            // }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Template Type" := 'RM';
    end;

    local procedure LoadOpeningBalances(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ItemOpeningBalance: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance;
    begin
        ItemOpeningBalance.SetRange(PostingDate, 0D, CalcDate('<-1D>', Rec."Starting Date"));
        ItemOpeningBalance.SetRange(DimensionCode, DimensionCode);
        SetItemQueryFilters(ItemOpeningBalance);
        if Rec."Shortcut Dimension 1 Code" <> '' then
            ItemOpeningBalance.SetFilter(Site, Rec."Shortcut Dimension 1 Code");
        ItemOpeningBalance.Open();
        while ItemOpeningBalance.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemOpeningBalance.ItemNo, ItemOpeningBalance.Site,
                Activity::OpeningBalance, ItemOpeningBalance.ItemLedgerEntryQuantity);
        ItemOpeningBalance.Close();
    end;

    local procedure LoadClosingBalances(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ItemClosingBalance: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal,Recycle,ClosingBalance;
    begin
        ItemClosingBalance.SetRange(PostingDate, 0D, Rec."Ending Date");
        ItemClosingBalance.SetRange(DimensionCode, DimensionCode);
        SetItemQueryFilters(ItemClosingBalance);
        if Rec."Shortcut Dimension 1 Code" <> '' then
            ItemClosingBalance.SetFilter(Site, Rec."Shortcut Dimension 1 Code");
        ItemClosingBalance.Open();
        while ItemClosingBalance.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemClosingBalance.ItemNo, ItemClosingBalance.Site,
                Activity::ClosingBalance, ItemClosingBalance.ItemLedgerEntryQuantity);
        ItemClosingBalance.Close();
    end;

    local procedure LoadOutputQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance;
    begin
        SetPeriodFilters(ItemMovement, DimensionCode);
        ItemMovement.SetFilter(ItemLedgerEntryType, '%1|%2',
            ValueEntry."Item Ledger Entry Type"::Output, ValueEntry."Item Ledger Entry Type"::"Assembly Output");
        ItemMovement.Open();
        while ItemMovement.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity::Output, ItemMovement.ItemLedgerEntryQuantity);
        ItemMovement.Close();
    end;

    local procedure LoadPurchaseQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance;
    begin
        SetPeriodFilters(ItemMovement, DimensionCode);
        ItemMovement.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Purchase);
        ItemMovement.SetFilter(DocumentTypeFilter, '%1|%2',
            ValueEntry."Document Type"::"Purchase Receipt", ValueEntry."Document Type"::"Purchase Invoice");
        // ItemMovement.SetFilter(InvoicedQuantityFilter, '>%1', 0);
        ItemMovement.Open();
        while ItemMovement.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity::Purchase, ItemMovement.ItemLedgerEntryQuantity);
        ItemMovement.Close();
    end;

    local procedure LoadSalesQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance;
    begin
        SetPeriodFilters(ItemMovement, DimensionCode);
        ItemMovement.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Sale);
        ItemMovement.SetFilter(DocumentTypeFilter, '%1|%2',
            ValueEntry."Document Type"::"Sales Shipment", ValueEntry."Document Type"::"Sales Invoice");
        // ItemMovement.SetFilter(InvoicedQuantityFilter, '<%1', 0);
        ItemMovement.Open();
        while ItemMovement.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity::Sales, ItemMovement.ItemLedgerEntryQuantity);
        ItemMovement.Close();
    end;

    local procedure LoadReturnQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
    begin
        SetPeriodFilters(ItemMovement, DimensionCode);
        ItemMovement.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Sale);
        ItemMovement.SetFilter(DocumentTypeFilter, '%1|%2',
            ValueEntry."Document Type"::"Sales Return Receipt",
            ValueEntry."Document Type"::"Sales Credit Memo");
        // ItemMovement.SetFilter(InvoicedQuantityFilter, '>%1', 0);
        AccumulateReturns(TempActivity, TempEntryNo, ItemMovement, "Item Ledger Entry Type"::Sale);

        ItemMovement.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Purchase);
        ItemMovement.SetFilter(DocumentTypeFilter, '%1|%2',
            ValueEntry."Document Type"::"Purchase Return Shipment",
            ValueEntry."Document Type"::"Purchase Credit Memo");
        // ItemMovement.SetFilter(InvoicedQuantityFilter, '<%1', 0);
        AccumulateReturns(TempActivity, TempEntryNo, ItemMovement, "Item Ledger Entry Type"::Purchase);
    end;

    local procedure AccumulateReturns(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; var ItemMovement: Query "RV Item Opening Balance"; EntryType: Enum "Item Ledger Entry Type")
    var
        ReturnQuantity: Decimal;
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance;
    begin
        ItemMovement.Open();
        while ItemMovement.Read() do begin
            ReturnQuantity := ItemMovement.ItemLedgerEntryQuantity;
            if EntryType = EntryType::Purchase then
                ReturnQuantity := ReturnQuantity;
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity::Return, ReturnQuantity);
        end;
        ItemMovement.Close();
    end;

    local procedure SetPeriodFilters(var ItemMovement: Query "RV Item Opening Balance"; DimensionCode: Code[20])
    begin
        ItemMovement.SetRange(PostingDate, Rec."Starting Date", Rec."Ending Date");
        ItemMovement.SetRange(DimensionCode, DimensionCode);
        SetItemQueryFilters(ItemMovement);
        if Rec."Shortcut Dimension 1 Code" <> '' then
            ItemMovement.SetFilter(Site, Rec."Shortcut Dimension 1 Code");
    end;

    local procedure SetItemQueryFilters(var ItemMovement: Query "RV Item Opening Balance")
    var
        Item: Record Item;
    begin
        ItemMovement.SetRange(ItemType, Item.Type::Inventory);
        if Rec."Item Filter" <> '' then
            ItemMovement.SetFilter(ItemNoFilter, Rec."Item Filter");
        ItemMovement.SetFilter(InventoryPostingGroup, GetInventoryPostingGroupFilter());
    end;

    local procedure GetInventoryPostingGroupFilter(): Text
    begin
        case Rec."Inventory Posting Group" of
            Rec."Inventory Posting Group"::FP:
                exit('FP*');
            Rec."Inventory Posting Group"::WP:
                exit('WIP');
            Rec."Inventory Posting Group"::RP:
                exit('SUB-RM');
            Rec."Inventory Posting Group"::RM:
                exit('RM');
            Rec."Inventory Posting Group"::" ":
                exit('FP*|WIP|SUB-RM|RM');
        end;
        Error(UnsupportedInventoryPostingGroupErr, Rec."Inventory Posting Group");
    end;

    local procedure LoadReasonQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20]; ReasonType: Enum "RV Reason Code Type")
    var
        ReasonCode: Record "Reason Code";
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal;
    begin
        case ReasonType of
            ReasonType::"Sample Dispose":
                Activity := Activity::SampleDispose;
            ReasonType::"Waste Scrap":
                Activity := Activity::WasteScrap;
            ReasonType::"Transfer Site":
                Activity := Activity::Transfer;
            ReasonType::Variance:
                Activity := Activity::Variance;
            ReasonType::Blank:
                Activity := Activity::Normal;
            else
                Error(UnsupportedReasonTypeErr, ReasonType);
        end;

        SetPeriodFilters(ItemMovement, DimensionCode);
        if ReasonType = ReasonType::"Transfer Site" then
            ItemMovement.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Transfer)
        else
            ItemMovement.SetFilter(ItemLedgerEntryType, '%1|%2',
                ValueEntry."Item Ledger Entry Type"::"Negative Adjmt.", ValueEntry."Item Ledger Entry Type"::"Positive Adjmt.");
        ItemMovement.SetFilter(InvoicedQuantityFilter, '<>%1', 0);

        // Entries without a reason code are treated as Blank-type adjustments or ordinary site transfers.
        if ReasonType in [ReasonType::Blank, ReasonType::"Transfer Site"] then
            AccumulateReasonQuantities(TempActivity, TempEntryNo, ItemMovement, '', Activity);

        ReasonCode.SetRange("RV_Reason Code Type", ReasonType);
        if ReasonCode.FindSet() then
            repeat
                AccumulateReasonQuantities(TempActivity, TempEntryNo, ItemMovement, ReasonCode.Code, Activity);
            until ReasonCode.Next() = 0;
    end;

    local procedure AccumulateReasonQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; var ItemMovement: Query "RV Item Opening Balance"; ReasonCodeValue: Code[10]; Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal)
    begin
        ItemMovement.SetRange(ReasonCode, ReasonCodeValue);
        ItemMovement.Open();
        while ItemMovement.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity, ItemMovement.InvoicedQuantity);
        ItemMovement.Close();
    end;

    local procedure LoadConsumptionQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ValueEntry: Record "Value Entry";
        ItemMovement: Query "RV Item Opening Balance";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal,Recycle;
    begin
        SetPeriodFilters(ItemMovement, DimensionCode);
        ItemMovement.SetFilter(ItemLedgerEntryType, '%1|%2',
            ValueEntry."Item Ledger Entry Type"::Consumption, ValueEntry."Item Ledger Entry Type"::"Assembly Consumption");
        ItemMovement.SetFilter(InvoicedQuantityFilter, '<>%1', 0);
        ItemMovement.Open();
        while ItemMovement.Read() do
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemMovement.ItemNo, ItemMovement.Site,
                Activity::Consumption, ItemMovement.ItemLedgerEntryQuantity);
        ItemMovement.Close();

        LoadRecycleQuantities(TempActivity, TempEntryNo, DimensionCode);
    end;

    local procedure LoadRecycleQuantities(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; DimensionCode: Code[20])
    var
        ItemRecycle: Query "RV Item Recycle Quantity";
        Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal,Recycle;
    begin
        ItemRecycle.SetRange(PostingDate, Rec."Starting Date", Rec."Ending Date");
        ItemRecycle.SetRange(DimensionCode, DimensionCode);
        if Rec."Item Filter" <> '' then
            ItemRecycle.SetFilter(ItemNoFilter, Rec."Item Filter");
        ItemRecycle.SetFilter(InventoryPostingGroup, GetInventoryPostingGroupFilter());
        if Rec."Shortcut Dimension 1 Code" <> '' then
            ItemRecycle.SetFilter(Site, Rec."Shortcut Dimension 1 Code");
        ItemRecycle.Open();
        // The consumption total already includes recycle, so move the recycle part to its own column.
        while ItemRecycle.Read() do begin
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemRecycle.ItemNo, ItemRecycle.Site,
                Activity::Recycle, ItemRecycle.ItemLedgerEntryQuantity);
            AddActivityQuantity(
                TempActivity, TempEntryNo, ItemRecycle.ItemNo, ItemRecycle.Site,
                Activity::Consumption, -ItemRecycle.ItemLedgerEntryQuantity);
        end;
        ItemRecycle.Close();
    end;

    local procedure RemoveZeroQuantityRows(var TempActivity: Record "RV Item Inventory Detail" temporary)
    begin
        TempActivity.Reset();
        TempActivity.SetRange("Opening Balance Quantity", 0);
        TempActivity.SetRange("Output Quantity", 0);
        TempActivity.SetRange("Purchase Quantity", 0);
        TempActivity.SetRange("Sales Quantity", 0);
        TempActivity.SetRange("Return Quantity", 0);
        TempActivity.SetRange("Sample/Dispose Quantity", 0);
        TempActivity.SetRange("Consumption Quantity", 0);
        TempActivity.SetRange("Recycle Quantity", 0);
        TempActivity.SetRange("Waste/Scrap Quantity", 0);
        TempActivity.SetRange("Transfer Quantity", 0);
        TempActivity.SetRange("Variance Quantity", 0);
        TempActivity.SetRange("Closing Balance Quantity", 0);
        TempActivity.DeleteAll();
        TempActivity.Reset();
    end;

    local procedure AddActivityQuantity(var TempActivity: Record "RV Item Inventory Detail" temporary; var TempEntryNo: Integer; ItemNo: Code[20]; SiteCode: Code[20]; Activity: Option OpeningBalance,Output,Purchase,Sales,Return,SampleDispose,Consumption,WasteScrap,Transfer,Variance,Normal,Recycle,ClosingBalance; Quantity: Decimal)
    var
        IsNew: Boolean;
        Item: Record Item;
        RVSetup: record "RV RIKEVITA Setup";
    begin
        TempActivity.SetRange("Item No.", ItemNo);
        TempActivity.SetRange("Starting Date", 0D);
        TempActivity.SetRange("Ending Date", 0D);
        TempActivity.SetRange(Site, SiteCode);
        IsNew := not TempActivity.FindFirst();
        if IsNew then begin
            TempActivity.Init();
            TempEntryNo += 1;
            TempActivity."Entry No." := TempEntryNo;
            TempActivity."Item No." := ItemNo;
            TempActivity.Site := SiteCode;
        end;

        case Activity of
            Activity::OpeningBalance:
                TempActivity."Opening Balance Quantity" += Quantity;
            Activity::Output:
                TempActivity."Output Quantity" += Quantity;
            Activity::Purchase:
                TempActivity."Purchase Quantity" += Quantity;
            Activity::Sales:
                TempActivity."Sales Quantity" += Quantity;
            Activity::Return:
                TempActivity."Return Quantity" += Quantity;
            Activity::SampleDispose:
                TempActivity."Sample/Dispose Quantity" += Quantity;
            Activity::Consumption:
                TempActivity."Consumption Quantity" += Quantity;
            Activity::Recycle:
                TempActivity."Recycle Quantity" += Quantity;
            Activity::ClosingBalance:
                TempActivity."Closing Balance Quantity" += Quantity;
            Activity::WasteScrap:
                TempActivity."Waste/Scrap Quantity" += Quantity;
            Activity::Transfer:
                TempActivity."Transfer Quantity" += Quantity;
            Activity::Variance:
                TempActivity."Variance Quantity" += Quantity;
            Activity::Normal:
                begin
                    RVSetup.Get();
                    Item.Get(ItemNo);
                    case Item."Inventory Posting Group" OF
                        RVSetup."FP Inventory Posting Group",
                        RVSetup."WIP Inventory Posting Group":
                            TempActivity."Output Quantity" += Quantity;
                        else
                            TempActivity."Purchase Quantity" += Quantity;
                    end;
                end;
        end;

        if IsNew then
            TempActivity.Insert()
        else
            TempActivity.Modify();
    end;

    local procedure GetStandardCost(ItemNo: Code[20]; PeriodCode: Code[50]; HasStandardCostPeriod: Boolean): Decimal
    var
        StandardCostDetail: Record "Standard Cost Element Details";
    begin
        if HasStandardCostPeriod and StandardCostDetail.Get(PeriodCode, ItemNo) then
            exit(StandardCostDetail."Direct Dep. Exp." +
                StandardCostDetail."Direct Fixed Cost" +
                StandardCostDetail."Direct Labor Cost" +
                StandardCostDetail."Electricity Fee" +
                StandardCostDetail."Gas Fee" +
                StandardCostDetail."Indirect Cost" +
                StandardCostDetail."Raw Material Cost" +
                StandardCostDetail."Package Material Cost" +
                StandardCostDetail.Water);
        exit(0);
    end;

    var
        InvalidDateRangeErr: Label 'The ending date must not be earlier than the starting date.';
        ItemNotFoundErr: Label 'Item %1 no longer exists. Collect Data again.', Comment = '%1 = item number';
        NoStandardCostPeriodQst: Label 'No standard cost period covers the entire period from %1 to %2. Do you want to continue with zero standard costs?', Comment = '%1 = starting date, %2 = ending date';
        TestDataGeneratedMsg: Label 'Test data was posted. Item Filter is now %1 and Site Filter is now %2. Run Collect Data to measure the batch.', Comment = '%1 = item filter, %2 = site filter';
        UnsupportedInventoryPostingGroupErr: Label 'Inventory posting group %1 is not supported.', Comment = '%1 = inventory posting group';
        UnsupportedReasonTypeErr: Label 'Reason code type %1 is not supported.', Comment = '%1 = reason code type';
}
