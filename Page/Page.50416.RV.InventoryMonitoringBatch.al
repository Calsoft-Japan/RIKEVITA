page 50416 "RV Invy. Monitoring Batch"
{
    ApplicationArea = All;
    Caption = 'Inventory Monitoring by Batch';
    PageType = Card;
    //UsageCategory = tasks;
    SourceTable = "RV Invy. Available Name";
    Permissions = tabledata "Warehouse Entry" = m;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Inventory Valuation Date"; Rec."Inventory Valuation Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
                field("Location Filter"; Rec."Location Filter")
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
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the value of the Site field.', Comment = '%';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the value of the Inventory Owner Code field.', Comment = '%';
                }
                /*
                field("Stock Status"; Rec."Stock Status")
                {
                    ToolTip = 'Specifies the value of the Stock Status field.', Comment = '%';
                }*/

                field("Item Filter"; Rec."Item Filter")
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
            Part(DeliverySchedulingLines; "RV.Stock Balance Lines Batch")
            {
                ApplicationArea = All;
                Caption = 'Stock Lines';
                UpdatePropagation = Both;
                SubPageLink = "Available Invy. Name" = field(Name), "Template Name" = const('MBATCH');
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
                var
                    WarehouseEntry: Record "Warehouse Entry";
                    WarehouseEntry1: Record "Warehouse Entry";
                    Vendor: Record Vendor;
                    Item: Record Item;
                    ItemLedgerEntry: Record "Item Ledger Entry";
                    Location: Record Location;
                    ItemNo: Code[20];
                    LocationCode: Code[10];
                    LotNo: Code[50];
                    VariantCode: Code[10];
                    SITECODE: Code[20];
                    OwnerCode: Code[20];
                    ProcessedInventoryGroups: Dictionary of [Text, Boolean];
                    ProcessedBinGroups: Dictionary of [Text, Boolean];
                    GroupKey: Text;
                    BinGroupKey: Text;
                    //Bin: Record Bin;
                    BinCode: Code[20];
                begin
                    Rec.TestField("Inventory Valuation Date");
                    GlobalRIKEVITASetup.Get();
                    //Inventory Quantity and Amount Information
                    /*StandardCostPeriod.reset;
                    StandardCostPeriod.Setfilter("Effective Start Date", '<=%1', Rec."Inventory Valuation Date");
                    StandardCostPeriod.Setfilter("Effective End Date", '>=%1', Rec."Inventory Valuation Date");
                    IF NOT StandardCostPeriod.FindLast() then begin
                        if NOT Dialog.Confirm('No found effective standart cost with the valuation date, Do you continute ?') then
                            Error('');
                        StandardCostPeriod.Init();
                    end;
                    */

                    UpdateSITECODE;//update the SITE Dim. Code in Warehouse Entry table
                    AvailableInvyLine.Reset();
                    AvailableInvyLine.SetRange("Available Invy. Name", Rec.Name);
                    AvailableInvyLine.DeleteAll();
                    AvailableInvyLine."Available Invy. Name" := Rec.Name;
                    EntryNo := 1;
                    ValidateConfiguredDimensions();
                    ItemLedgerEntry.Reset();
                    ItemLedgerEntry.SetRange("Posting Date", 0D, Rec."Inventory Valuation Date");
                    if Rec."Location Filter" <> '' then
                        ItemLedgerEntry.SetFilter("Location Code", Rec."Location Filter");
                    if Rec."Shortcut Dimension 1 Code" <> '' then begin
                        ItemLedgerEntry.SetFilter("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
                    end;
                    if Rec."Shortcut Dimension 2 Code" <> '' then begin
                        ItemLedgerEntry.SetFilter("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
                    end;
                    if Rec."Item Filter" <> '' then
                        ItemLedgerEntry.SetFilter("Item No.", Rec."Item Filter");
                    if ItemLedgerEntry.FindSet() then begin
                        DataCollectedTime := Time();
                        repeat
                            GroupKey := StrSubstNo('%1:%2%3:%4%5:%6%7:%8',
                                StrLen(ItemLedgerEntry."Item No."), ItemLedgerEntry."Item No.",
                                StrLen(ItemLedgerEntry."Location Code"), ItemLedgerEntry."Location Code",
                                StrLen(ItemLedgerEntry."Lot No."), ItemLedgerEntry."Lot No.",
                                StrLen(ItemLedgerEntry."Variant Code"), ItemLedgerEntry."Variant Code");
                            if not ProcessedInventoryGroups.ContainsKey(GroupKey) then begin
                                ProcessedInventoryGroups.Add(GroupKey, true);
                                ItemNo := ItemLedgerEntry."Item No.";
                                LocationCode := ItemLedgerEntry."Location Code";
                                LotNo := ItemLedgerEntry."Lot No.";
                                VariantCode := ItemLedgerEntry."Variant Code";
                                IF Location.Get(LocationCode) then begin
                                    if Location."Bin Mandatory" = true Then begin
                                        WarehouseEntry.Reset();
                                        WarehouseEntry.SetRange("Item No.", ItemLedgerEntry."Item No.");
                                        WarehouseEntry.SetRange("Location Code", ItemLedgerEntry."Location Code");
                                        WarehouseEntry.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
                                        WarehouseEntry.SetRange("Variant Code", ItemLedgerEntry."Variant Code");
                                        WarehouseEntry.SetRange("Registering Date", 0D, Rec."Inventory Valuation Date");
                                        if rec."Shortcut Dimension 1 Code" <> '' then begin
                                            //if GlobalRIKEVITASetup."SITE Dim. Code" = GlobalGLSetup."Global Dimension 1 Code" then
                                            WarehouseEntry.SetRange(WarehouseEntry."RV_Dimension 1 Code", Rec."Shortcut Dimension 1 Code")
                                            //else
                                            //    WarehouseEntry.SetRange(WarehouseEntry."RV Owner Code", Rec."Shortcut Dimension 1 Code");
                                        end;
                                        if rec."Shortcut Dimension 2 Code" <> '' then begin
                                            //if GlobalRIKEVITASetup."SITE Dim. Code" = GlobalGLSetup."Global Dimension 2 Code" then
                                            WarehouseEntry.SetRange(WarehouseEntry."RV_Dimension 2 Code", Rec."Shortcut Dimension 2 Code")
                                            //else
                                            //    WarehouseEntry.SetRange(WarehouseEntry."RV Owner Code", Rec."Shortcut Dimension 2 Code");
                                            //WarehouseEntry.SetFilter("RV Owner Code", Rec."Shortcut Dimension 2 Code");
                                        end;
                                        if WarehouseEntry.FindSet() then begin
                                            repeat
                                                BinCode := WarehouseEntry."Bin Code";
                                                SITECODE := WarehouseEntry."RV_Dimension 1 Code";
                                                OwnerCode := WarehouseEntry."RV_Dimension 2 Code";
                                                BinGroupKey := StrSubstNo('%1|%2:%3%4:%5%6:%7|%8:%9%10:%11%12:%13',
                                                    GroupKey,
                                                    StrLen(BinCode), BinCode,
                                                    StrLen(SITECODE), SITECODE,
                                                    StrLen(OwnerCode), OwnerCode,
                                                    StrLen(WarehouseEntry."Item No."), WarehouseEntry."Item No.",
                                                    StrLen(WarehouseEntry."Location Code"), WarehouseEntry."Location Code",
                                                    StrLen(WarehouseEntry."Lot No."), WarehouseEntry."Lot No.");
                                                if not ProcessedBinGroups.ContainsKey(BinGroupKey) then begin
                                                    ProcessedBinGroups.Add(BinGroupKey, true);
                                                    WarehouseEntry1.Reset();
                                                    WarehouseEntry1.CopyFilters(WarehouseEntry);
                                                    WarehouseEntry1.SetRange("Bin Code", BinCode);
                                                    WarehouseEntry1.SetRange("RV_Dimension 1 Code", SITECODE);
                                                    WarehouseEntry1.SetRange("RV_Dimension 2 Code", OwnerCode);
                                                    WarehouseEntry1.CalcSums("Qty. (Base)");
                                                    WarehouseEntry1."Bin Code" := BinCode;
                                                    if WarehouseEntry1."Qty. (Base)" <> 0 then
                                                        InsertInvyAvailableLineforBatch(ItemLedgerEntry, WarehouseEntry1, SITECODE, OwnerCode);
                                                end;
                                            until WarehouseEntry.Next() = 0;
                                        end;
                                    end else begin
                                        CollectNonBinInventory(ItemLedgerEntry);
                                    end;
                                end else begin
                                    CollectNonBinInventory(ItemLedgerEntry);
                                end;
                            end;
                        until ItemLedgerEntry.next = 0;
                    end;
                end;
            }
        }
    }
    procedure InsertInvyAvailableLineforBatch(ILE: Record "Item Ledger Entry"; WE: Record "Warehouse Entry"; GDM01: Code[20]; GDM02: Code[20])
    var
        Item: Record Item;
        LotInfo: Record "Lot No. Information";
        ItemCategory: Record "Item Category";
        GLSetup: Record "General Ledger Setup";
        location: Record Location;
        BinMaster: Record Bin;
        ItemUOM: Record "Item Unit of Measure";
        DefaultDim: Record "Default Dimension";
        QCHeader: Record "RV QC Header";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        Bins: Record "Bin";
    begin
        GLSetup.Get();
        AvailableInvyLine.Init();
        //Filter infromation
        AvailableInvyLine."Available Invy. Name" := Rec.Name;
        AvailableInvyLine."Template Name" := 'MBATCH';
        AvailableInvyLine."Entry No." := EntryNo;
        EntryNo += 1;
        AvailableInvyLine."Calculating Base Date" := rec."Inventory Valuation Date";
        AvailableInvyLine."Item No." := ILE."Item No.";

        //Item master infromation
        Item.get(ILE."Item No.");
        AvailableInvyLine."Item Description" := item.Description;
        AvailableInvyLine."Item Description 2" := item."Description 2";
        AvailableInvyLine.RSPO := item.RV_RSPO;
        AvailableInvyLine."Base Unit of Measure" := Item."Base Unit of Measure";
        AvailableInvyLine.Allergen := item.Allergen;
        //AvailableInvyLine."Derive Unit of Measure" :=
        AvailableInvyLine."Supp. Unit of Measure" := item."RV_Supp. Unit of Measure Code";
        AvailableInvyLine."Item Category Code" := Item."Item Category Code";
        DefaultDim.Reset();
        DefaultDim.SetRange("No.", ILE."Item No.");
        DefaultDim.SetRange("Table ID", 27);
        DefaultDim.SetRange("Dimension Code", GlobalRIKEVITASetup."Item Type Dim. Code");
        if DefaultDim.FindFirst() then
            AvailableInvyLine."Item Type" := DefaultDim."Dimension Value Code";
        DefaultDim.SetRange("Dimension Code", GlobalRIKEVITASetup."Segment Dim. Code");
        if DefaultDim.FindFirst() then
            AvailableInvyLine.Segment := DefaultDim."Dimension Value Code";

        //Inventory Information
        AvailableInvyLine."Shortcut Dimension 1 Code" := GDM01;
        AvailableInvyLine."Shortcut Dimension 2 Code" := GDM02;
        //AvailableInvyLine.Segment := ILE
        AvailableInvyLine.Location := ILE."Location Code";
        AvailableInvyLine."Lot No." := ILE."Lot No.";
        AvailableInvyLine."Bin Code" := WE."Bin Code";
        IF location.Get(ILE."Location Code") and (location."RV_Invy. Status" <> location."RV_Invy. Status"::Stock) Then
            AvailableInvyLine.Classification := Format(Location."RV_Invy. Status")
        else begin
            if BinMaster.Get(AvailableInvyLine.Location, WE."Bin Code") then
                AvailableInvyLine.Classification := Format(BinMaster."RV_Invy. Status")
        end;
        QCHeader.Reset();
        QCHeader.SetRange("Item No.", ILE."Item No.");
        QCHeader.SetRange("lot No.", ILE."Lot No.");
        //ItemLedgEntry.SetFilter(Quantity, '>%1', 0);
        if QCHeader.FindFirst() then begin
            AvailableInvyLine."Mfg. Date" := QCHeader."Manufacturing Date";
        end else begin
            If LotInfo.Get(ILE."Item No.", ILE."Variant Code", ILE."Lot No.") then begin
                if LotInfo."RV_Manufacture Date" <> 0D then
                    AvailableInvyLine."Mfg. Date" := LotInfo."RV_Manufacture Date"
                else
                    AvailableInvyLine."Mfg. Date" := ILE."Posting Date";
            end;
        end;
        //for PM material, the manufacturing date is not required, so set it to 0D
        if CopyStr(AvailableInvyLine."Item No.", 1, 2) = 'PM' then
            AvailableInvyLine."Mfg. Date" := 0D;

        if we."Bin Code" <> '' then
            AvailableInvyLine."Base Unit Invy. Qty." := WE."Qty. (Base)"
        else
            AvailableInvyLine."Base Unit Invy. Qty." := ILE.Quantity;
        if ItemUOM.Get(ILE."Item No.", AvailableInvyLine."Supp. Unit of Measure") then begin
            AvailableInvyLine."Supp. Unit Qty." := Round(AvailableInvyLine."Base Unit Invy. Qty." / ItemUOM."Qty. per Unit of Measure", 0.00001);
        end;
        AvailableInvyLine."Expiration Date" := ILE."Expiration Date";

        AvailableInvyLine."Aging(ECR Aging Period)" := Item."RV_ECR Ageing Period";
        If item."RV_Supp. Unit of Measure Code" <> '' then Begin
            ItemUnitOfMeasure.Get(item."No.", item."RV_Supp. Unit of Measure Code");
            availableInvyLine."UOM Conversion" := itemUnitOfMeasure."Qty. per Unit of Measure";
        end;
        availableInvyLine."UOM Conversion" := itemUnitOfMeasure."Qty. per Unit of Measure";
        availableInvyLine."Grade(RSPO Type)" := item."RV_RSPO Type";
        availableInvyLine."in. Collected Date" := Today();
        availableInvyLine."In. Collected Time" := DataCollectedTime;
        If Bins.get(ILE."Location Code", WE."Bin Code") then
            availableInvyLine."Zone Code" := Bins."Zone Code";
        //Cost Information
        /*StandardCostElent.Reset();
        StandardCostElent.SetRange("Item No.", ILE."Item No.");
        StandardCostElent.SetRange(StandardCostElent."Period Code", StandardCostPeriod.Code);
        If StandardCostElent.FindFirst() then begin
            AvailableInvyLine."Direct Dep. Exp." := StandardCostElent."Direct Dep. Exp.";
            AvailableInvyLine."Direct Dep. Exp. Amt." := Round(AvailableInvyLine."Direct Dep. Exp." * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Direct Fixed Cost" := StandardCostElent."Direct Fixed Cost";
            AvailableInvyLine."Direct Fixed Cost Amt." := Round(AvailableInvyLine."Direct Fixed Cost" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Direct Labor Cost" := StandardCostElent."Direct Labor Cost";
            AvailableInvyLine."Direct Labor Cost Amt." := Round(AvailableInvyLine."Direct Labor Cost" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Electricity Fee" := StandardCostElent."Electricity Fee";
            AvailableInvyLine."Electricity Fee Amt." := round(AvailableInvyLine."Electricity Fee" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Gas Fee" := StandardCostElent."Gas Fee";
            AvailableInvyLine."Gas Fee Amt." := Round(AvailableInvyLine."Gas Fee" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Indirect Cost" := StandardCostElent."Indirect Cost";
            AvailableInvyLine."Indirect Cost Amt." := Round(AvailableInvyLine."Indirect Cost" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Raw Material Cost" := StandardCostElent."Raw Material Cost";
            AvailableInvyLine."Raw Material Cost Amt." := Round(AvailableInvyLine."Raw Material Cost" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine."Package Material Cost" := StandardCostElent."Package Material Cost";
            AvailableInvyLine."Package Material Cost Amt." := Round(AvailableInvyLine."Package Material Cost" * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            AvailableInvyLine.Water := StandardCostElent.Water;
            AvailableInvyLine."Water Amt." := Round(AvailableInvyLine.Water * AvailableInvyLine."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");

            AvailableInvyLine."Unit Cost 1" := AvailableInvyLine."Direct Dep. Exp." +
                                               AvailableInvyLine."Direct Fixed Cost" +
                                               AvailableInvyLine."Direct Labor Cost" +
                                               AvailableInvyLine."Electricity Fee" +
                                               AvailableInvyLine."Gas Fee" +
                                               AvailableInvyLine."Indirect Cost" +
                                               AvailableInvyLine."Raw Material Cost" +
                                               AvailableInvyLine."Package Material Cost" +
                                               AvailableInvyLine.Water;
            AvailableInvyLine."Cost Amount 1" := AvailableInvyLine."Direct Dep. Exp. Amt." +
                                               AvailableInvyLine."Direct Fixed Cost Amt." +
                                               AvailableInvyLine."Direct Labor Cost Amt." +
                                               AvailableInvyLine."Electricity Fee Amt." +
                                               AvailableInvyLine."Gas Fee Amt." +
                                               AvailableInvyLine."Indirect Cost Amt." +
                                               AvailableInvyLine."Raw Material Cost Amt." +
                                               AvailableInvyLine."Package Material Cost Amt." +
                                               AvailableInvyLine."Water Amt.";

            //AvailableInvyLine."Unit Cost 2"
            //AvailableInvyLine."Cost Amount 2"

            //AvailableInvyLine."Unit Cost 3"
            //AvailableInvyLine."Cost Amount 3"

            //AvailableInvyLine."Roll Unit Cost"
            //AvailableInvyLine."Roll Cost Amount"

        end;*/
        AvailableInvyLine.Insert();
    end;

    local procedure UpdateSITECODE()
    var
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseEntry1: Record "Warehouse Entry";
        WhseItemEntryRelation: Record "Whse. Item Entry Relation";
        ItemLedgerEntry: Record "Item Ledger Entry";
        LastProcessedEntryNo: Integer;
        DimensionValue1: Code[20];
        DimensionValue2: Code[20];
        FoundItemLedgerEntry: Boolean;
    begin
        GlobalRIKEVITASetup.Get();
        ValidateConfiguredDimensions();

        WarehouseEntry.SetFilter("Entry No.", '>%1', GlobalRIKEVITASetup."Updated Warehouse Entry No.");
        if WarehouseEntry.FindSet(true) then begin
            repeat
                DimensionValue1 := '';
                DimensionValue2 := '';
                FoundItemLedgerEntry := false;
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Document No.", warehouseentry."Reference No.");
                ItemLedgerEntry.SetRange("Item No.", WarehouseEntry."Item No.");
                ItemLedgerEntry.SetRange("Location Code", WarehouseEntry."Location Code");
                ItemLedgerEntry.SetRange("Variant Code", WarehouseEntry."Variant Code");
                ItemLedgerEntry.SetRange("Lot No.", WarehouseEntry."Lot No.");
                ItemLedgerEntry.SetRange("Quantity", WarehouseEntry."Qty. (Base)");
                if ItemLedgerEntry.FindSet() then
                    repeat
                        DimensionValue1 := ItemLedgerEntry."Global Dimension 1 Code";
                        DimensionValue2 := ItemLedgerEntry."Global Dimension 2 Code";
                        FoundItemLedgerEntry := true;
                    until (ItemLedgerEntry.Next() = 0) or FoundItemLedgerEntry;
                if not FoundItemLedgerEntry then begin
                    if warehouseentry."Qty. (Base)" > 0 then begin
                        WarehouseEntry1.reset;
                        WarehouseEntry1.SetRange("Reference No.", WarehouseEntry."Reference No.");
                        WarehouseEntry1.setRange("Lot No.", WarehouseEntry."Lot No.");
                        warehouseEntry1.setRange("Item No.", WarehouseEntry."Item No.");
                        warehouseEntry1.setRange("Location Code", WarehouseEntry."Location Code");
                        warehouseEntry1.SetRange("Variant Code", WarehouseEntry."Variant Code");
                        if WarehouseEntry1.FindFirst() then begin
                            DimensionValue1 := WarehouseEntry1."RV_Dimension 1 Code";
                            DimensionValue2 := WarehouseEntry1."RV_Dimension 2 Code";
                            FoundItemLedgerEntry := true;
                        end;
                    end else begin
                        WarehouseEntry1.reset;
                        WarehouseEntry1.setRange("Lot No.", WarehouseEntry."Lot No.");
                        warehouseEntry1.setRange("Item No.", WarehouseEntry."Item No.");
                        warehouseEntry1.setRange("Location Code", WarehouseEntry."Location Code");
                        warehouseEntry1.SetRange("Variant Code", WarehouseEntry."Variant Code");
                        warehouseEntry1.setRange("Bin Code", WarehouseEntry."Bin Code");
                        warehouseEntry1.SetFilter("Entry No.", '<%1', WarehouseEntry."Entry No.");
                        warehouseEntry1.SetFilter("Quantity", '>0');
                        if WarehouseEntry1.FindLast() then begin
                            DimensionValue1 := WarehouseEntry1."RV_Dimension 1 Code";
                            DimensionValue2 := WarehouseEntry1."RV_Dimension 2 Code";
                            FoundItemLedgerEntry := true;
                        end;
                    end;
                end;
                if FoundItemLedgerEntry then begin
                    WarehouseEntry."RV_Dimension 1 Code" := DimensionValue1;
                    WarehouseEntry."RV_Dimension 2 Code" := DimensionValue2;
                    WarehouseEntry.Modify(true);
                end;
                LastProcessedEntryNo := WarehouseEntry."Entry No.";
            until WarehouseEntry.Next() = 0;

            GlobalRIKEVITASetup."Updated Warehouse Entry No." := LastProcessedEntryNo;
            GlobalRIKEVITASetup.Modify(true);
            COMMIT;
        end;
    end;

    local procedure ValidateConfiguredDimensions()
    begin
        GlobalRIKEVITASetup.TestField("SITE Dim. Code");
        GlobalRIKEVITASetup.TestField("Internal Use Dim. Code");
        GlobalGLSetup.Get();
        if (GlobalRIKEVITASetup."SITE Dim. Code" <> GlobalGLSetup."Global Dimension 1 Code") and
           (GlobalRIKEVITASetup."SITE Dim. Code" <> GlobalGLSetup."Global Dimension 2 Code")
        then
            Error('SITE Dimension Code must be configured as Global Dimension 1 or Global Dimension 2.');
        if (GlobalRIKEVITASetup."Internal Use Dim. Code" <> GlobalGLSetup."Global Dimension 1 Code") and
           (GlobalRIKEVITASetup."Internal Use Dim. Code" <> GlobalGLSetup."Global Dimension 2 Code")
        then
            Error('Internal Use Dimension Code must be configured as Global Dimension 1 or Global Dimension 2.');
        if GlobalRIKEVITASetup."Internal Use Dim. Code" = GlobalRIKEVITASetup."SITE Dim. Code" then
            Error('Internal Use Dimension Code and SITE Dimension Code must be different.');
    end;

    local procedure GetDimensionValue(ILE: Record "Item Ledger Entry"; DimensionCode: Code[20]): Code[20]
    begin
        if DimensionCode = GlobalGLSetup."Global Dimension 1 Code" then
            exit(ILE."Global Dimension 1 Code");
        if DimensionCode = GlobalGLSetup."Global Dimension 2 Code" then
            exit(ILE."Global Dimension 2 Code");
        Error('Dimension %1 is not configured as a global dimension.', DimensionCode);
    end;

    local procedure CollectNonBinInventory(ILE: Record "Item Ledger Entry")
    var
        ItemLedgerEntry2: Record "Item Ledger Entry";
        ItemLedgerEntry3: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        GDim01: Code[20];
        GDim02: Code[20];
        AggregatedQuantity: Decimal;
        ProcessedDimensionPairs: Dictionary of [Text, Boolean];
        DimensionPairKey: Text;
    begin
        ItemLedgerEntry2.CopyFilters(ILE);
        ItemLedgerEntry2.SetRange("Item No.", ILE."Item No.");
        ItemLedgerEntry2.SetRange("Location Code", ILE."Location Code");
        ItemLedgerEntry2.SetRange("Lot No.", ILE."Lot No.");
        ItemLedgerEntry2.SetRange("Variant Code", ILE."Variant Code");
        if Rec."Shortcut Dimension 1 Code" <> '' then begin
            ItemLedgerEntry2.SetFilter("Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
        end;
        if Rec."Shortcut Dimension 2 Code" <> '' then begin
            ItemLedgerEntry2.SetFilter("Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");
        end;
        if ItemLedgerEntry2.FindSet() then begin
            repeat
                //SiteCode := GetDimensionValue(ItemLedgerEntry2, GlobalRIKEVITASetup."SITE Dim. Code");
                //OwnerCode := GetDimensionValue(ItemLedgerEntry2, GlobalRIKEVITASetup."Owner Dim. Code");
                GDim01 := ItemLedgerEntry2."Global Dimension 1 Code";
                GDim02 := ItemLedgerEntry2."Global Dimension 2 Code";
                DimensionPairKey := StrSubstNo('%1:%2%3:%4',
                    StrLen(GDim01), GDim01, StrLen(GDim02), GDim02);
                if not ProcessedDimensionPairs.ContainsKey(DimensionPairKey) then begin
                    ProcessedDimensionPairs.Add(DimensionPairKey, true);
                    ItemLedgerEntry3.Reset();
                    ItemLedgerEntry3.CopyFilters(ItemLedgerEntry2);
                    ItemLedgerEntry3.SetRange("Item No.", ILE."Item No.");
                    ItemLedgerEntry3.SetRange("Location Code", ILE."Location Code");
                    ItemLedgerEntry3.SetRange("Lot No.", ILE."Lot No.");
                    ItemLedgerEntry3.SetRange("Variant Code", ILE."Variant Code");
                    itemLedgerEntry3.SetRange("Global Dimension 1 Code", GDim01);
                    itemLedgerEntry3.SetRange("Global Dimension 2 Code", GDim02);
                    ItemLedgerEntry3.CalcSums(Quantity);
                    AggregatedQuantity := ItemLedgerEntry3.Quantity;
                    if (AggregatedQuantity <> 0) and ItemLedgerEntry3.FindFirst() then begin
                        ItemLedgerEntry3.Quantity := AggregatedQuantity;
                        Clear(WarehouseEntry);
                        InsertInvyAvailableLineforBatch(ItemLedgerEntry3, WarehouseEntry, GDim01, GDim02);
                    end;
                end;
            until ItemLedgerEntry2.Next() = 0;
        end;
    end;


    var
        AvailableInvyLine: record "RV.Available Invy. Line";
        GlobalRIKEVITASetup: Record "RV RIKEVITA Setup";
        StandardCostElent: Record "Standard Cost Element Details";
        StandardCostPeriod: Record "Standard Cost Element Period";
        GlobalGLSetup: Record "General Ledger Setup";
        EntryNo: Integer;
        DataCollectedTime: Time;
}