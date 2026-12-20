/// <summary>
/// Codeunit RV Post Results Line Process (ID 50603)
/// FDD010 2026/02/23: New. (Stephen)
/// </summary>
codeunit 50603 "RV Post Prod Result Line Proc."
{
    TableNo = 50601;
    trigger OnRun()
    begin
        ProdResultJournalLine.Reset();
        ProdResultJournalLine.CopyFilters(Rec);
        if ProdResultJournalLine.FindSet() then begin
            CreateProdJournal();
        end;
    end;

    var
        ProdResultJournalLine: Record "RV Prod. Result Journal Line";
        ProdResultJournalLineTmp: Record "RV Prod. Result Journal Line" temporary;
        PstProdResJnlLine: Record "RV Pst. Prod. Res. Jnl. Line";
        ItemJnlTemplate: Record "Item Journal Template";
        ItemJnlBatch: Record "Item Journal Batch";
        ItemJnlLine: Record "Item Journal Line";
        ProdOrderLine: Record "Prod. Order Line";
        ProdOrderRtngLine: Record "Prod. Order Routing Line";
        ProdOrderComp: Record "Prod. Order Component";
        ToTemplateName: Code[10];
        ToBatchName: Code[10];
        NextLineNo: Integer;
        Text000: Label '%1 journal';
        Text003: Label 'DEFAULT';
        Text004: Label 'Production Journal';

    procedure CreateProdJournal()
    var
        ItemJnlPostBatch: CODEUNIT "Item Jnl.-Post Batch";
        JournalErrorsMgt: codeunit "Journal Errors Mgt.";
        ItemJnlCreated: Boolean;
    begin
        ProdResultJournalLineTmp.Reset();
        ProdResultJournalLineTmp.DeleteAll();

        SetTemplateAndBatchName();
        DeleteJnlLines(ToTemplateName, ToBatchName, ProdResultJournalLine."Prod. Order No.", ProdResultJournalLine."Prod. Order Line No.");

        ProdOrderLine.get(ProdOrderLine.Status::Released,
                ProdResultJournalLine."Prod. Order No.",
                ProdResultJournalLine."Prod. Order Line No.");
        repeat
            case ProdResultJournalLine."Data Type" of
                ProdResultJournalLine."Data Type"::"Adjust Output",
                ProdResultJournalLine."Data Type"::"Planned Output":
                    begin
                        if (ProdResultJournalLine.Quantity <> 0)
                        or (ProdResultJournalLine."Scrap Quantity" <> 0) then begin
                            CreateOutputJnlLine();
                            ItemJnlCreated := true;
                        end;
                    end;
                ProdResultJournalLine."Data Type"::"Adjust Consumption",
                    ProdResultJournalLine."Data Type"::"Planned Consumption",
                ProdResultJournalLine."Data Type"::"Recycle Consumption",
                ProdResultJournalLine."Data Type"::"By-Product Output":
                    begin
                        if ProdResultJournalLine.Quantity <> 0 then begin
                            CreateConsumptionJnlLine();
                            ItemJnlCreated := true;
                        end;
                    end;
            end;

            ProdResultJournalLineTmp.Init();
            ProdResultJournalLineTmp.TransferFields(ProdResultJournalLine);
            ProdResultJournalLineTmp.Insert();
        until ProdResultJournalLine.Next() = 0;
        if not ItemJnlCreated then
            error(JournalErrorsMgt.GetNothingToPostErrorMsg());

        Clear(ItemJnlPostBatch);
        ItemJnlPostBatch.SetSuppressCommit(true);
        ItemJnlPostBatch.Run(ItemJnlLine);

        ProdResultJournalLineTmp.Reset();
        if ProdResultJournalLineTmp.FindSet() then begin
            repeat
                PstProdResJnlLine.Init();
                PstProdResJnlLine.TransferFields(ProdResultJournalLineTmp);
                PstProdResJnlLine."Entry No." := 0;
                PstProdResJnlLine.Insert();

                ProdResultJournalLine.Get(ProdResultJournalLineTmp."Batch Name", ProdResultJournalLineTmp."Journal Line No.");
                ProdResultJournalLine.Delete();
            until ProdResultJournalLineTmp.Next() = 0;
        end;
    end;

    procedure SetTemplateAndBatchName()
    var
        PageTemplate: Option Item,Transfer,"Phys. Inventory",Revaluation,Consumption,Output,Capacity,"Prod. Order";
        User: Text;
        IsHandled: Boolean;
        PageID: Integer;
    begin
        PageID := Page::"Production Journal";
        PageTemplate := PageTemplate::"Prod. Order";

        ItemJnlTemplate.Reset();
        ItemJnlTemplate.SetRange("Page ID", PageID);
        ItemJnlTemplate.SetRange(Recurring, false);
        ItemJnlTemplate.SetRange(Type, PageTemplate);
        if not ItemJnlTemplate.FindFirst() then begin
            ItemJnlTemplate.Init();
            ItemJnlTemplate.Recurring := false;
            ItemJnlTemplate.Validate(Type, PageTemplate);
            ItemJnlTemplate.Validate("Page ID");

            ItemJnlTemplate.Name := Format(ItemJnlTemplate.Type, MaxStrLen(ItemJnlTemplate.Name));
            ItemJnlTemplate.Description := StrSubstNo(Text000, ItemJnlTemplate.Type);
            ItemJnlTemplate.Insert();
        end;

        ToTemplateName := ItemJnlTemplate.Name;
        ToBatchName := '';
        User := UpperCase(UserId); // Uppercase in case of Windows Login
        if User <> '' then
            if (StrLen(User) < MaxStrLen(ItemJnlLine."Journal Batch Name")) and (ItemJnlLine."Journal Batch Name" <> '') then
                ToBatchName := CopyStr(ItemJnlLine."Journal Batch Name", 1, MaxStrLen(ItemJnlLine."Journal Batch Name") - 1) + 'A'
            else
                ToBatchName := DelChr(CopyStr(User, 1, MaxStrLen(ItemJnlLine."Journal Batch Name")), '>', '0123456789');
        if ToBatchName = '' then
            ToBatchName := Text003;
        if not ItemJnlBatch.Get(ToTemplateName, ToBatchName) then begin
            ItemJnlBatch.Init();
            ItemJnlBatch."Journal Template Name" := ItemJnlTemplate.Name;
            ItemJnlBatch.SetupNewBatch();
            ItemJnlBatch.Name := ToBatchName;
            ItemJnlBatch.Description := Text004;
            ItemJnlBatch.Insert(true);
        end;
    end;

    procedure DeleteJnlLines(TemplateName: Code[10]; BatchName: Code[10]; ProdOrderNo: Code[20]; ProdOrderLineNo: Integer)
    var
        ItemJnlLine2: Record "Item Journal Line";
        ReservEntry: Record "Reservation Entry";
        IsHandled: Boolean;
    begin
        ItemJnlLine2.Reset();
        ItemJnlLine2.SetRange("Journal Template Name", TemplateName);
        ItemJnlLine2.SetRange("Journal Batch Name", BatchName);
        ItemJnlLine2.SetRange("Order Type", ItemJnlLine2."Order Type"::Production);
        // ItemJnlLine2.SetRange("Order No.", ProdOrderNo);
        // if ProdOrderLineNo <> 0 then
        // ItemJnlLine2.SetRange("Order Line No.", ProdOrderLineNo);
        if ItemJnlLine2.Find('-') then begin
            repeat
                if ReservEntryExist(ItemJnlLine2, ReservEntry) then
                    ReservEntry.DeleteAll(true);
            until ItemJnlLine2.Next() = 0;

            ItemJnlLine2.DeleteAll(true);
        end;
    end;

    procedure ReservEntryExist(ItemJnlLine2: Record "Item Journal Line"; var ReservEntry: Record "Reservation Entry"): Boolean
    begin
        ReservEntry.Reset();
        ReservEntry.SetCurrentKey(
          "Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line");
        ReservEntry.SetRange("Source ID", ItemJnlLine2."Journal Template Name");
        ReservEntry.SetRange("Source Ref. No.", ItemJnlLine2."Line No.");
        ReservEntry.SetRange("Source Type", DATABASE::"Item Journal Line");
        ReservEntry.SetRange("Source Subtype", ItemJnlLine2."Entry Type");
        ReservEntry.SetRange("Source Batch Name", ItemJnlLine2."Journal Batch Name");
        ReservEntry.SetRange("Source Prod. Order Line", 0);
        if not ReservEntry.IsEmpty() then
            exit(true);

        exit(false);
    end;

    procedure CreateOutputJnlLine()
    var
        CreateReservEntry: Codeunit "Create Reserv. Entry";
        TempReservEntry: Record "Reservation Entry" temporary;
        LotNoInfo: Record "Lot No. Information";
        Item: Record Item;
        ExpireDate: Date;
        PostingDate: Date;
    begin
        ItemJnlLine.Init();
        ItemJnlLine."Journal Template Name" := ToTemplateName;
        ItemJnlLine."Journal Batch Name" := ToBatchName;
        ItemJnlLine."Line No." := NextLineNo;
        if ProdResultJournalLine."Manufacturing Date" <> 0D then
            PostingDate := ProdResultJournalLine."Manufacturing Date"
        else
            PostingDate := WorkDate();
        ItemJnlLine.Validate("Posting Date", PostingDate);
        ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::Output);
        ItemJnlLine.Validate("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.Validate("Order No.", ProdOrderLine."Prod. Order No.");
        ItemJnlLine.Validate("Order Line No.", ProdOrderLine."Line No.");
        ItemJnlLine.Validate("Item No.", ProdOrderLine."Item No.");
        ItemJnlLine.Validate("Variant Code", ProdOrderLine."Variant Code");
        ItemJnlLine.Validate("Location Code", ProdResultJournalLine."Location Code");
        ItemJnlLine.Validate("Bin Code", ProdResultJournalLine."Bin Code");
        ItemJnlLine.Validate("Dimension Set ID", ProdOrderLine."Dimension Set ID");
        if ProdResultJournalLine."Bin Code" <> '' then
            ItemJnlLine.Validate("Bin Code", ProdResultJournalLine."Bin Code");
        ItemJnlLine.Validate("Routing No.", ProdOrderLine."Routing No.");
        ItemJnlLine.Validate("Routing Reference No.", ProdOrderLine."Routing Reference No.");
        ItemJnlLine.Validate("Operation No.", ProdResultJournalLine."Operation No.");
        ItemJnlLine.Validate("Unit of Measure Code", ProdResultJournalLine.UOM);
        ItemJnlLine.Validate("Setup Time", 0);
        ItemJnlLine.Validate("Run Time", 0);
        ItemJnlLine.Validate("Output Quantity", ProdResultJournalLine.Quantity);
        ItemJnlLine.Validate("Scrap Quantity", ProdResultJournalLine."Scrap Quantity");
        if ProdOrderRtngLine.get(ProdOrderRtngLine.Status::Released,
                    ProdResultJournalLine."Prod. Order No.",
                    ProdResultJournalLine."Prod. Order Line No.",
                    ProdResultJournalLine."Routing No.",
                    ProdResultJournalLine."Operation No.") then
            ItemJnlLine."Flushing Method" := ProdOrderRtngLine."Flushing Method";
        ItemJnlLine.Insert();
        NextLineNo += 10000;
        if ProdResultJournalLine."Lot No." <> '' then begin
            TempReservEntry.Init();
            TempReservEntry."Lot No." := ProdResultJournalLine."Lot No.";

            CreateReservEntry.CreateReservEntryFor(
                Database::"Item Journal Line",
                ItemJnlLine."Entry Type".AsInteger(),
                ItemJnlLine."Journal Template Name",
                ItemJnlLine."Journal Batch Name",
                0,
                ItemJnlLine."Line No.",
                ItemJnlLine."Qty. per Unit of Measure",
                ItemJnlLine.Quantity,
                ItemJnlLine."Quantity (Base)",
                TempReservEntry
                );

            Item.get(ItemJnlLine."Item No.");

            ExpireDate := ProdResultJournalLine."Expire Date";
            // if ExpireDate = 0D then
            //     if ProdResultJournalLine."Manufacturing Date" <> 0D then
            //         ExpireDate := CalcDate(Item."Expiration Calculation", ProdResultJournalLine."Manufacturing Date");
            CreateReservEntry.SetDates(0D, ExpireDate);

            CreateReservEntry.CreateEntry(
            ItemJnlLine."Item No.",
            ItemJnlLine."Variant Code",
            ItemJnlLine."Location Code",
            '',
            PostingDate,
            PostingDate,
            0,
            Enum::"Reservation Status"::Prospect
            );
            if not LotNoInfo.Get(ItemJnlLine."Item No.", ItemJnlLine."Variant Code", ProdResultJournalLine."Lot No.") then begin
                LotNoInfo.Init();
                LotNoInfo."Item No." := ItemJnlLine."Item No.";
                LotNoInfo."Variant Code" := ItemJnlLine."Variant Code";
                LotNoInfo."Lot No." := ProdResultJournalLine."Lot No.";
                LotNoInfo."RV_Manufacture Date" := PostingDate;
                LotNoInfo.Insert();
            end;
        end;
    end;

    procedure CreateConsumptionJnlLine()
    var
        CreateReservEntry: Codeunit "Create Reserv. Entry";
        TempReservEntry: Record "Reservation Entry" temporary;
        PostingDate: Date;
        ExpireDate: Date;
    begin
        ItemJnlLine.Init();
        ItemJnlLine."Journal Template Name" := ToTemplateName;
        ItemJnlLine."Journal Batch Name" := ToBatchName;
        ItemJnlLine."Line No." := NextLineNo;
        //PostingDate := ProdResultJournalLine."Manufacturing Date";
        PostingDate := WorkDate();
        if PostingDate = 0D then
            PostingDate := WorkDate();
        ItemJnlLine.Validate("Posting Date", PostingDate);
        ItemJnlLine.Validate("Entry Type", ItemJnlLine."Entry Type"::Consumption);
        ItemJnlLine.Validate("Order Type", ItemJnlLine."Order Type"::Production);
        ItemJnlLine.Validate("Order No.", ProdResultJournalLine."Prod. Order No.");
        ItemJnlLine.Validate("Source No.", ProdOrderLine."Item No.");
        ItemJnlLine.Validate("Item No.", ProdResultJournalLine."Item No.");
        ItemJnlLine.Validate("Unit of Measure Code", ProdResultJournalLine.UOM);
        ItemJnlLine.Description := ProdOrderComp.Description;
        if ProdResultJournalLine."Data Type" = ProdResultJournalLine."Data Type"::"By-Product Output" then
            ItemJnlLine.Validate(Quantity, -1 * ProdResultJournalLine.Quantity)
        else
            ItemJnlLine.Validate(Quantity, ProdResultJournalLine.Quantity);

        ProdOrderComp.Reset();
        ProdOrderComp.SetCurrentKey(Status, "Prod. Order No.", "Routing Link Code");
        ProdOrderComp.SetRange(Status, ProdOrderComp.Status);
        ProdOrderComp.SetRange("Prod. Order No.", ProdOrderLine."Prod. Order No.");
        ProdOrderComp.SetRange("Prod. Order Line No.", ProdOrderLine."Line No.");
        ProdOrderComp.SetRange("Line No.", ProdResultJournalLine."Prod. Order Comp. Line No.");
        ItemJnlLine.Validate("Location Code", ProdResultJournalLine."Location Code");
        ItemJnlLine.Validate("Bin Code", ProdResultJournalLine."Bin Code");
        ItemJnlLine."Variant Code" := ProdResultJournalLine."Variant Code";
        if ProdOrderComp.FindFirst() then begin
            // ItemJnlLine.Validate("Location Code", ProdOrderComp."Location Code");
            // ItemJnlLine.Validate("Bin Code", ProdOrderLine."Bin Code");
            ItemJnlLine.Validate("Dimension Set ID", ProdOrderComp."Dimension Set ID");
            // ItemJnlLine."Variant Code" := ProdOrderComp."Variant Code";
            ItemJnlLine.Validate("Prod. Order Comp. Line No.", ProdOrderComp."Line No.");
            ItemJnlLine."Flushing Method" := ProdOrderComp."Flushing Method";
        end;
        ItemJnlLine.Validate("Order Line No.", ProdResultJournalLine."Prod. Order Line No.");
        ItemJnlLine.Insert();

        NextLineNo += 10000;

        TempReservEntry.Init();
        TempReservEntry."Lot No." := ProdResultJournalLine."Lot No.";

        CreateReservEntry.CreateReservEntryFor(
            Database::"Item Journal Line",
            ItemJnlLine."Entry Type".AsInteger(),
            ItemJnlLine."Journal Template Name",
            ItemJnlLine."Journal Batch Name",
            0,
            ItemJnlLine."Line No.",
            ItemJnlLine."Qty. per Unit of Measure",
            ItemJnlLine.Quantity,
            ItemJnlLine."Quantity (Base)",
            TempReservEntry
            );

        ExpireDate := ProdResultJournalLine."Expire Date";
        CreateReservEntry.SetDates(0D, ExpireDate);

        CreateReservEntry.CreateEntry(
        ItemJnlLine."Item No.",
        ItemJnlLine."Variant Code",
        ItemJnlLine."Location Code",
        '',
        PostingDate,
        PostingDate,
        0,
        Enum::"Reservation Status"::Surplus
        );
    end;

    procedure CreateArchive()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order Lines", 'OnAfterInitProdOrderLine', '', false, false)]
    local procedure SetProdOrderLineBinCodeFromItemLocationRoutingBin(
        var ProdOrderLine: Record "Prod. Order Line";
        ProdOrder: Record "Production Order";
        SalesLine: Record "Sales Line")
    begin
        SetProdOrderLineBinCode(ProdOrderLine);
    end;

    [EventSubscriber(ObjectType::Table, database::"Prod. Order Line", OnValidateLocationCodeOnBeforeCreateDim, '', false, false)]
    local procedure ProdOrderLineOnBeforeValidateLocationCode(var Rec: Record "Prod. Order Line")
    begin
        SetProdOrderLineBinCode(Rec);
    end;

    [EventSubscriber(ObjectType::Table, database::"Prod. Order Line", OnAfterValidateEvent, 'Routing No.', false, false)]
    local procedure ProdOrderLineOnAfterDeleteProdOrderRtngLines(var Rec: Record "Prod. Order Line")
    begin
        SetProdOrderLineBinCode(Rec);
    end;

    local procedure SetProdOrderLineBinCode(var ProdOrderLine: Record "Prod. Order Line")
    var
        ItemLocationRoutingBin: Record "RV Item Location Routing Bin";
    begin
        if ItemLocationRoutingBin.Get(
            ProdOrderLine."Item No.",
            ProdOrderLine."Location Code",
            ProdOrderLine."Routing No.")
        then begin
            if ItemLocationRoutingBin."Bin Code" <> '' then
                ProdOrderLine.Validate("Bin Code", ItemLocationRoutingBin."Bin Code");
        end else begin
            if ItemLocationRoutingBin.Get(
                '',
                ProdOrderLine."Location Code",
                ProdOrderLine."Routing No.") then
                if ItemLocationRoutingBin."Bin Code" <> '' then
                    ProdOrderLine.Validate("Bin Code", ItemLocationRoutingBin."Bin Code");
        end;
    end;

    // 1) 生产订单刷新（Calculate Prod. Order）
    //    事件位于标准赋值 "Location Code" := SKU."Components at Location" 之后、
    //    取组件SKU（冲销方式）和 GetDefaultBin 之前，因此冲销方式和库位都会按新仓库重新计算。
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnTransferBOMProcessItemOnBeforeGetPlanningParameters', '', false, false)]
    local procedure SetLocationOnProdOrderRefresh(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line"; StockkeepingUnit: Record "Stockkeeping Unit")
    var
        LocationCode: Code[10];
    begin
        if not GetConsumptionLocation(ProdOrderComponent."Item No.", LocationCode) then
            exit;
        ProdOrderComponent.validate("Location Code", LocationCode);
    end;
    // 优先级：物料卡 "CS Consumption Location Code"（非空时）
    //        > 标准逻辑（成品SKU / 制造设置 Components at Location / 订单行仓库）

    procedure GetConsumptionLocation(ItemNo: Code[20]; var LocationCode: Code[10]): Boolean
    var
        Item: Record Item;
        RVSetup: Record "RV RIKEVITA Setup";
    begin
        if ItemNo = '' then
            exit(false);
        if not Item.Get(ItemNo) then
            exit(false);
        if not Item.IsInventoriableType() then
            exit(false);
        RVSetup.Get();
        RVSetup.TestField("FP Inventory Posting Group");
        //if Item."Inventory Posting Group" <> RVSetup."FP Inventory Posting Group" then
        //    exit(false);
        if StrPos(FORMAT(RVSetup."FP Inventory Posting Group"), Format(Item."Inventory Posting Group")) = 0 then
            exit(false);
        RVSetup.TestField("FP Inter-Use Location");
        LocationCode := RVSetup."FP Inter-Use Location";
        exit(true);
    end;

    // 2) MPS / MRP 计划（Planning Line Management）
    //    此事件在标准已按原仓库取完组件SKU冲销方式之后触发，因此需要按新仓库重取冲销方式。
    //    事件之后标准会调用 PlanningComponent.GetDefaultBin()，库位按新仓库计算。
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Mfg. Planning Line Management", 'OnTransferBOMOnBeforeGetDefaultBin', '', false, false)]
    local procedure SetLocationOnPlanning(var PlanningComponent: Record "Planning Component"; var ProductionBOMLine: Record "Production BOM Line"; RequisitionLine: Record "Requisition Line"; var StockkeepingUnit: Record "Stockkeeping Unit")
    var
        CompSKU: Record "Stockkeeping Unit";
        PlanningGetParameters: Codeunit "Planning-Get Parameters";
        LocationCode: Code[10];
    begin
        if not GetConsumptionLocation(PlanningComponent."Item No.", LocationCode) then
            exit;
        PlanningComponent.Validate("Location Code", LocationCode);
        PlanningGetParameters.AtSKU(CompSKU, PlanningComponent."Item No.", PlanningComponent."Variant Code", LocationCode);
        PlanningComponent.validate("Flushing Method", CompSKU."Flushing Method");
    end;
    // 3) 在生产订单组件页面手工新增组件时
    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Component", 'OnValidateItemNoOnAfterUpdateUOMFromItem', '', false, false)]
    local procedure SetLocationOnManualComponent(var ProdOrderComponent: Record "Prod. Order Component")
    var
        LocationCode: Code[10];
    begin
        if not GetConsumptionLocation(ProdOrderComponent."Item No.", LocationCode) then
            exit;
        ProdOrderComponent.Validate("Location Code", LocationCode);
    end;
    // 3) 在生产订单组件页面手工新增组件时
    [EventSubscriber(ObjectType::Table, Database::"Planning Component", 'OnBeforeInsertEvent', '', false, false)]
    local procedure Insert99000862()
    var
        IsHandled: Boolean;
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", 'OnBeforeConfirmExceededCapacity', '', false, false)]
    local procedure WMSMgtOnBeforeConfirmExceededCapacity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, database::"Lot No. Information", OnBeforeInsertEvent, '', false, false)]
    local procedure LotNoInfoOnBeforeInsert(var Rec: Record "Lot No. Information")
    var
        IsHandled: Boolean;
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, database::"Item Journal Line", OnBinCodeOnCheckProdOrderCompBinCodeCheckNeeded, '', false, false)]
    local procedure OnBinCodeOnCheckProdOrderCompBinCodeCheckNeeded(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracking Management", OnAfterCreateLotInformation, '', false, false)]
    local procedure OnAfterCreateLotInformation(var LotNoInfo: Record "Lot No. Information"; var TrackingSpecification: Record "Tracking Specification")
    var
        IsHandled: Boolean;
    begin
        if TrackingSpecification."RV_Manufacture Date" <> 0D then begin
            LotNoInfo."RV_Manufacture Date" := TrackingSpecification."RV_Manufacture Date";
            LotNoInfo.Modify();
        end;
    end;
}
