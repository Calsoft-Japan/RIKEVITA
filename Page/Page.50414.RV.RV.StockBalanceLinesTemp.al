page 50414 "RV.Stock Balance Lines Temp"
{
    ApplicationArea = All;
    Caption = 'Stock Balance Lines';
    PageType = ListPart;
    DeleteAllowed = false;
    InsertAllowed = false;
    modifyAllowed = false;
    LinksAllowed = true;
    SourceTable = "RV.Available Invy. Line";
    SourceTableTemporary = true;
    Permissions = tabledata "Warehouse Entry" = m;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the value of the Item Description field.', Comment = '%';
                }
                field("Item Description 2"; Rec."Item Description 2")
                {
                    ToolTip = 'Specifies the value of the Item Description 2 field.', Comment = '%';
                }
                field("Grade(RSPO Type)"; Rec."Grade(RSPO Type)")
                {
                    ToolTip = 'Specifies the value of the Grade (RSPO Type) field.', Comment = '%';
                }
                field("Item Type"; Rec."Item Type")
                {
                    ToolTip = 'Specifies the value of the Item Type field.', Comment = '%';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                }
                field(Allergen; Rec.Allergen)
                {
                    ToolTip = 'Specifies the value of the Allergen field.', Comment = '%';
                }
                field(RSPO; Rec.RSPO)
                {
                    ToolTip = 'Specifies the value of the RSPO field.', Comment = '%';
                }
                field(Segment; Rec.Segment)
                {
                    ToolTip = 'Specifies the value of the Site field.', Comment = '%';
                }
                field(Site; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the value of the Site field.', Comment = '%';
                }
                field("Owner Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the inventory owner dimension value.';
                }

                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.', Comment = '%';
                }

                /*field("Sub Lot No."; Rec."Sub Lot No.")
                {
                    ToolTip = 'Specifies the value of the Sub Lot No. field.', Comment = '%';
                }*/
                field("Zone Code"; Rec."Zone Code")
                {
                    ToolTip = 'Specifies the value of the Zone Code field.', Comment = '%';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the value of the Bin Code field.', Comment = '%';
                }

                field("Base Unit Invy. Qty."; Rec."Base Unit Invy. Qty.")
                {
                    ToolTip = 'Specifies the value of the Base Unit Invy. Qty. field.', Comment = '%';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Base Unit of Measure field.', Comment = '%';
                }

                field("Supp. Unit Qty."; Rec."Supp. Unit Qty.")
                {
                    ToolTip = 'Specifies the value of the Supp. Invy. Qty. field.', Comment = '%';
                }
                field("Supp. Unit of Measure"; Rec."Supp. Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Supp. Unit of Measure field.', Comment = '%';
                }
                field("UOM Conversion"; Rec."UOM Conversion")
                {
                    ToolTip = 'Specifies the value of the UOM Conversion field.', Comment = '%';
                }
                field("Mfg. Date"; Rec."Mfg. Date")
                {
                    ToolTip = 'Specifies the value of the Mfg. Date field.', Comment = '%';
                }

                field("Expiration Date"; Rec."Expiration Date")
                {
                    ToolTip = 'Specifies the value of the Expiration Date field.', Comment = '%';
                }
                field(Classification; Rec.Classification)
                {
                    ToolTip = 'Specifies the value of the Classification field.', Comment = '%';
                }

                field("Aging(ECR Aging Period)"; Rec."Aging(ECR Aging Period)")
                {
                    ToolTip = 'Specifies the value of the ECR Aging Period field.', Comment = '%';
                }
                field("In. Collected Date"; Rec."In. Collected Date")
                {
                    ToolTip = 'Specifies the value of the In. Collected Date field.', Comment = '%';
                }
                field("In. Collected Time"; Rec."In. Collected Time")
                {
                    ToolTip = 'Specifies the value of the In. Collected Time field.', Comment = '%';
                }

                /*field("Unit Cost 1"; Rec."Unit Cost 1")
                {
                    ToolTip = 'Specifies the value of the Unit Cost 1 field.', Comment = '%';
                }
                field("Cost Amount 1"; Rec."Cost Amount 1")
                {
                    ToolTip = 'Specifies the value of the Cost Amount 1 field.', Comment = '%';
                }
                field("Unit Cost 2"; Rec."Unit Cost 2")
                {
                    ToolTip = 'Specifies the value of the Unit Cost 2 field.', Comment = '%';
                }
                field("Cost Amount 2"; Rec."Cost Amount 2")
                {
                    ToolTip = 'Specifies the value of the Cost Amount 2 field.', Comment = '%';
                }
                /*field("Unit Cost 3"; Rec."Unit Cost 3")
                {
                    ToolTip = 'Specifies the value of the Unit Cost 3 field.', Comment = '%';
                }
                field("Cost Amount 3"; Rec."Cost Amount 3")
                {
                    ToolTip = 'Specifies the value of the Cost Amount 3 field.', Comment = '%';
                }

                field("Roll Unit Cost"; Rec."Roll Unit Cost")
                {
                    ToolTip = 'Specifies the value of the Roll Unit Cost field.', Comment = '%';
                }
                field("Roll Cost Amount"; Rec."Roll Cost Amount")
                {
                    ToolTip = 'Specifies the value of the Roll Cost Amount field.', Comment = '%';
                }*/
                field("Derive Unit of Measure"; Rec."Derive Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Derive Unit of Measure field.', Comment = '%';
                }
                /*field("Direct Dep. Exp."; Rec."Direct Dep. Exp.")
                {
                    ToolTip = 'Specifies the value of the Direct Dep. Exp. field.', Comment = '%';
                }
                field("Direct Dep. Exp. Amt."; Rec."Direct Dep. Exp. Amt.")
                {
                    ToolTip = 'Specifies the value of the Direct Dep. Exp. Amt. field.', Comment = '%';
                }
                field("Direct Fixed Cost"; Rec."Direct Fixed Cost")
                {
                    ToolTip = 'Specifies the value of the Direct Fixed Cost field.', Comment = '%';
                }
                field("Direct Fixed Cost Amt."; Rec."Direct Fixed Cost Amt.")
                {
                    ToolTip = 'Specifies the value of the Direct Fixed Cost Amt. field.', Comment = '%';
                }
                field("Direct Labor Cost"; Rec."Direct Labor Cost")
                {
                    ToolTip = 'Specifies the value of the Direct Labor Cost field.', Comment = '%';
                }
                field("Direct Labor Cost Amt."; Rec."Direct Labor Cost Amt.")
                {
                    ToolTip = 'Specifies the value of the Direct Labor Cost Amt. field.', Comment = '%';
                }
                field("Electricity Fee"; Rec."Electricity Fee")
                {
                    ToolTip = 'Specifies the value of the Electricity Fee field.', Comment = '%';
                }
                field("Electricity Fee Amt."; Rec."Electricity Fee Amt.")
                {
                    ToolTip = 'Specifies the value of the Electricity Fee Amt. field.', Comment = '%';
                }

                field("Raw Material Cost"; Rec."Raw Material Cost")
                {
                    ToolTip = 'Specifies the value of the Raw Material Cost field.', Comment = '%';
                }
                field("Raw Material Cost Amt."; Rec."Raw Material Cost Amt.")
                {
                    ToolTip = 'Specifies the value of the Raw Material Cost Amt. field.', Comment = '%';
                }
                field("Package Material Cost"; Rec."Package Material Cost")
                {
                    ToolTip = 'Specifies the value of the Package Material Cost field.', Comment = '%';
                }
                field("Package Material Cost Amt."; Rec."Package Material Cost Amt.")
                {
                    ToolTip = 'Specifies the value of the Package Material Cost Amt. field.', Comment = '%';
                }
                field("Gas Fee"; Rec."Gas Fee")
                {
                    ToolTip = 'Specifies the value of the Gas Fee field.', Comment = '%';
                }
                field("Gas Fee Amt."; Rec."Gas Fee Amt.")
                {
                    ToolTip = 'Specifies the value of the Gas Fee Amt. field.', Comment = '%';
                }
                field("Indirect Cost"; Rec."Indirect Cost")
                {
                    ToolTip = 'Specifies the value of the Indirect Cost field.', Comment = '%';
                }
                field("Indirect Cost Amt."; Rec."Indirect Cost Amt.")
                {
                    ToolTip = 'Specifies the value of the Indirect Cost Amt. field.', Comment = '%';
                }
                field(Water; Rec.Water)
                {
                    ToolTip = 'Specifies the value of the Water field.', Comment = '%';
                }
                field("Water Amt."; Rec."Water Amt.")
                {
                    ToolTip = 'Specifies the value of the Water Amt. field.', Comment = '%';
                }*/
            }
        }
    }

    procedure SetHeaderFilter(NewInventoryValuationDate: Date; NewItemFilter: Text; NewLocationFilter: Text; NewShortcutDimension1Code: Text; NewShortcutDimension2Code: Text)
    begin
        InventoryValuationDate := NewInventoryValuationDate;
        ItemFilter := NewItemFilter;
        LocationFilter := NewLocationFilter;
        ShortcutDimension1Code := NewShortcutDimension1Code;
        ShortcutDimension2Code := NewShortcutDimension2Code;
    end;

    procedure CollectData()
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
        if InventoryValuationDate = 0D then
            Error('Inventory Valuation Date is not specified');
        GlobalRIKEVITASetup.Get();
        //Inventory Quantity and Amount Information
        /*StandardCostPeriod.reset;
        StandardCostPeriod.Setfilter("Effective Start Date", '<=%1', InventoryValuationDate);
        StandardCostPeriod.Setfilter("Effective End Date", '>=%1', InventoryValuationDate);
        IF NOT StandardCostPeriod.FindLast() then begin
            if NOT Dialog.Confirm('No found effective standart cost with the valuation date, Do you continute ?') then
                Error('');
            StandardCostPeriod.Init();
        end;
        */
        UpdateSITECODE;//update the SITE Dim. Code in Warehouse Entry table

        Rec.Reset();
        Rec.DeleteAll();

        EntryNo := 1;
        ValidateConfiguredDimensions();
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Posting Date", 0D, InventoryValuationDate);
        if LocationFilter <> '' then
            ItemLedgerEntry.SetFilter("Location Code", LocationFilter);
        if ShortcutDimension1Code <> '' then begin
            ItemLedgerEntry.SetFilter("Global Dimension 1 Code", ShortcutDimension1Code);
        end;
        if ShortcutDimension2Code <> '' then begin
            ItemLedgerEntry.SetFilter("Global Dimension 2 Code", ShortcutDimension2Code);
        end;
        if ItemFilter <> '' then
            ItemLedgerEntry.SetFilter("Item No.", ItemFilter);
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
                            WarehouseEntry.SetRange("Registering Date", 0D, InventoryValuationDate);
                            if ShortcutDimension1Code <> '' then begin
                                //if GlobalRIKEVITASetup."SITE Dim. Code" = GlobalGLSetup."Global Dimension 1 Code" then
                                WarehouseEntry.SetRange(WarehouseEntry."RV_Dimension 1 Code", ShortcutDimension1Code)
                                //else
                                //    WarehouseEntry.SetRange(WarehouseEntry."RV Owner Code", ShortcutDimension1Code);
                            end;
                            if ShortcutDimension2Code <> '' then begin
                                //if GlobalRIKEVITASetup."SITE Dim. Code" = GlobalGLSetup."Global Dimension 2 Code" then
                                WarehouseEntry.SetRange(WarehouseEntry."RV_Dimension 2 Code", ShortcutDimension2Code)
                                //else
                                //    WarehouseEntry.SetRange(WarehouseEntry."RV Owner Code", ShortcutDimension2Code);
                                //WarehouseEntry.SetFilter("RV Owner Code", ShortcutDimension2Code);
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
                                            InsertInvyAvailableLine(ItemLedgerEntry, WarehouseEntry1, SITECODE, OwnerCode);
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
        if ShortcutDimension1Code <> '' then begin
            ItemLedgerEntry2.SetFilter("Global Dimension 1 Code", ShortcutDimension1Code);
        end;
        if ShortcutDimension2Code <> '' then begin
            ItemLedgerEntry2.SetFilter("Global Dimension 2 Code", ShortcutDimension2Code);
        end;
        if ItemLedgerEntry2.FindSet() then begin
            //DataCollectedTime := Time();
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
                        InsertInvyAvailableLine(ItemLedgerEntry3, WarehouseEntry, GDim01, GDim02);
                    end;
                end;
            until ItemLedgerEntry2.Next() = 0;
        end;
    end;

    procedure InsertInvyAvailableLine(ILE: Record "Item Ledger Entry"; WE: Record "Warehouse Entry"; GDM01: Code[20]; GDM02: Code[20])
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
        Bins: Record "Bin";
        ItemUnitOfMeasure: Record "Item Unit of Measure";

    begin
        GLSetup.Get();
        Rec.Init();
        //Filter infromation

        Rec."Entry No." := EntryNo;
        EntryNo += 1;
        Rec."Calculating Base Date" := InventoryValuationDate;
        Rec."Item No." := ILE."Item No.";

        //Item master infromation
        Item.get(ILE."Item No.");
        Rec."Item Description" := item.Description;
        Rec."Item Description 2" := item."Description 2";
        Rec.RSPO := item.RV_RSPO;
        Rec."Base Unit of Measure" := Item."Base Unit of Measure";
        Rec.Allergen := item.Allergen;
        //AvailableInvyLine."Derive Unit of Measure" :=
        Rec."Supp. Unit of Measure" := item."RV_Supp. Unit of Measure Code";
        Rec."Item Category Code" := Item."Item Category Code";
        DefaultDim.Reset();
        DefaultDim.SetRange("No.", ILE."Item No.");
        DefaultDim.SetRange("Table ID", 27);
        DefaultDim.SetRange("Dimension Code", GlobalRIKEVITASetup."Item Type Dim. Code");
        if DefaultDim.FindFirst() then
            Rec."Item Type" := DefaultDim."Dimension Value Code";
        DefaultDim.SetRange("Dimension Code", GlobalRIKEVITASetup."Segment Dim. Code");
        if DefaultDim.FindFirst() then
            Rec.Segment := DefaultDim."Dimension Value Code";

        //Inventory Information
        Rec."Shortcut Dimension 1 Code" := GDM01;
        Rec."Shortcut Dimension 2 Code" := GDM02;
        //Rec.Segment := ILE
        Rec.Location := ILE."Location Code";
        Rec."Lot No." := ILE."Lot No.";
        Rec."Bin Code" := WE."Bin Code";
        IF location.Get(ILE."Location Code") and (location."RV_Invy. Status" <> location."RV_Invy. Status"::Stock) Then
            Rec.Classification := Format(Location."RV_Invy. Status")
        else begin
            if BinMaster.Get(Rec.Location, WE."Bin Code") then
                Rec.Classification := Format(BinMaster."RV_Invy. Status")
        end;

        QCHeader.Reset();
        QCHeader.SetRange("Item No.", ILE."Item No.");
        QCHeader.SetRange("lot No.", ILE."Lot No.");
        //ItemLedgEntry.SetFilter(Quantity, '>%1', 0);
        if QCHeader.FindFirst() then begin
            Rec."Mfg. Date" := QCHeader."Manufacturing Date";
        end else begin
            If LotInfo.Get(ILE."Item No.", ILE."Variant Code", ILE."Lot No.") then begin
                if LotInfo."RV_Manufacture Date" <> 0D then
                    Rec."Mfg. Date" := LotInfo."RV_Manufacture Date"
                else
                    Rec."Mfg. Date" := ILE."Posting Date";
            end;
        end;
        //for PM material, the manufacturing date is not required, so set it to 0D
        if CopyStr(Rec."Item No.", 1, 2) = 'PM' then
            Rec."Mfg. Date" := 0D;

        if we."Bin Code" <> '' then
            Rec."Base Unit Invy. Qty." := WE."Qty. (Base)"
        else
            Rec."Base Unit Invy. Qty." := ILE.Quantity;
        if ItemUOM.Get(ILE."Item No.", Rec."Supp. Unit of Measure") then begin
            Rec."Supp. Unit Qty." := Round(Rec."Base Unit Invy. Qty." / ItemUOM."Qty. per Unit of Measure", 0.00001);
        end;
        Rec."Expiration Date" := ILE."Expiration Date";
        Rec."Aging(ECR Aging Period)" := Item."RV_ECR Ageing Period";
        If item."RV_Supp. Unit of Measure Code" <> '' then Begin
            ItemUNitOfMeasure.Get(item."No.", item."RV_Supp. Unit of Measure Code");
            Rec."UOM Conversion" := itemUnitOfMeasure."Qty. per Unit of Measure";
        end;
        Rec."UOM Conversion" := itemUnitOfMeasure."Qty. per Unit of Measure";
        Rec."Grade(RSPO Type)" := item."RV_RSPO Type";
        Rec."in. Collected Date" := Today();
        Rec."In. Collected Time" := DataCollectedTime;
        If Bins.get(ILE."Location Code", WE."Bin Code") then
            Rec."Zone Code" := Bins."Zone Code";
        //Cost Information
        //not necessary display for SCM
        /*StandardCostElent.Reset();
        StandardCostElent.SetRange("Item No.", ILE."Item No.");
        StandardCostElent.SetRange(StandardCostElent."Period Code", StandardCostPeriod.Code);
        If StandardCostElent.FindFirst() then begin
            Rec."Direct Dep. Exp." := StandardCostElent."Direct Dep. Exp.";
            Rec."Direct Dep. Exp. Amt." := Round(Rec."Direct Dep. Exp." * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Direct Fixed Cost" := StandardCostElent."Direct Fixed Cost";
            Rec."Direct Fixed Cost Amt." := Round(Rec."Direct Fixed Cost" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Direct Labor Cost" := StandardCostElent."Direct Labor Cost";
            Rec."Direct Labor Cost Amt." := Round(Rec."Direct Labor Cost" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Electricity Fee" := StandardCostElent."Electricity Fee";
            Rec."Electricity Fee Amt." := round(Rec."Electricity Fee" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Gas Fee" := StandardCostElent."Gas Fee";
            Rec."Gas Fee Amt." := Round(Rec."Gas Fee" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Indirect Cost" := StandardCostElent."Indirect Cost";
            Rec."Indirect Cost Amt." := Round(Rec."Indirect Cost" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Raw Material Cost" := StandardCostElent."Raw Material Cost";
            Rec."Raw Material Cost Amt." := Round(Rec."Raw Material Cost" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Package Material Cost" := StandardCostElent."Package Material Cost";
            Rec."Package Material Cost Amt." := Round(Rec."Package Material Cost" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");
            Rec."Water" := StandardCostElent.Water;
            Rec."Water Amt." := Round(Rec."Water" * Rec."Base Unit Invy. Qty.",
            GLSetup."Amount Rounding Precision");

            Rec."Unit Cost 1" := Rec."Direct Dep. Exp." +
                                   Rec."Direct Fixed Cost" +
                                   Rec."Direct Labor Cost" +
                                   Rec."Electricity Fee" +
                                   Rec."Gas Fee" +
                                               Rec."Indirect Cost" +
                                               Rec."Raw Material Cost" +
                                               Rec."Package Material Cost" +
                                               Rec.Water;
            Rec."Cost Amount 1" := Rec."Direct Dep. Exp. Amt." +
                                               Rec."Direct Fixed Cost Amt." +
                                               Rec."Direct Labor Cost Amt." +
                                               Rec."Electricity Fee Amt." +
                                               Rec."Gas Fee Amt." +
                                               Rec."Indirect Cost Amt." +
                                               Rec."Raw Material Cost Amt." +
                                               Rec."Package Material Cost Amt." +
                                               Rec."Water Amt.";

            //AvailableInvyLine."Unit Cost 2"
            //AvailableInvyLine."Cost Amount 2"

            //AvailableInvyLine."Unit Cost 3"
            //AvailableInvyLine."Cost Amount 3"

            //AvailableInvyLine."Roll Unit Cost"
            //AvailableInvyLine."Roll Cost Amount"

        end;*/
        Rec.Insert();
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


    procedure SetTempSelectionFilter(var TempLine: Record "RV.Available Invy. Line" temporary)
    begin
        TempLine.Copy(Rec, true);              // ShareTable = true，share the memory table in part page
        CurrPage.SetSelectionFilter(TempLine); // got the selection filter from part page, and set it to the temp table
    end;

    var
        GlobalRIKEVITASetup: Record "RV RIKEVITA Setup";
        GlobalGLSetup: Record "General Ledger Setup";
        StandardCostElent: Record "Standard Cost Element Details";
        StandardCostPeriod: Record "Standard Cost Element Period";
        EntryNo: Integer;
        InventoryValuationDate: Date;
        LocationFilter: Text;
        ShortcutDimension1Code: Text;
        ShortcutDimension2Code: Text;
        ItemFilter: Text;
        DataCollectedTime: Time;
}
