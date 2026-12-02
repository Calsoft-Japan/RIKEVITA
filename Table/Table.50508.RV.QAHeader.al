/// <summary>
/// Table RV QA Header (ID 50508)
/// FDD039 2026/02/23: New. (Mike)
/// FDD039 2026/02/23: 1023-Zhao  (Zhao)
/// </summary>
table 50508 "RV QA Header"
{
    Caption = 'QA Header';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "COA No."; Code[20])
        {
            Caption = 'COA No.';
        }
        field(2; "Ref. Order Type QA"; Enum "RV Ref. Order Type QA")
        {
            Caption = 'Ref. Order Type';
        }
        field(3; "Order No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(6; "Ship-to Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(7; "Ship-to Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
        }
        field(8; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Ship-to Customer No."));
        }
        field(9; Mark; Text[250])
        {
            Caption = 'Mark';
        }
        field(10; "QA Status"; Enum "RV QA Status")
        {
            Caption = 'QA Status';
        }
        field(11; "QA Checked By"; Text[50])
        {
            Caption = 'QA Checked By';
        }
        field(12; "QA Approved By"; Text[50])
        {
            Caption = 'QA Approved By';
        }
        field(13; "QA Checked Remark"; Text[150])
        {
            Caption = 'QA Checked Remark';
            trigger OnValidate()
            begin
                ValidateQACheckedRemark();
            end;
        }
        field(14; "QA Approved Remark"; Text[150])
        {
            Caption = 'QA Approved Remark';
            trigger OnValidate()
            begin
                ValidateQAApprovedRemark();
            end;
        }
        field(16; "COA Created Date"; Date)
        {
            Caption = 'COA Created Date';
        }
        field(17; "QA Checked Date"; Date)
        {
            Caption = 'QA Checked Date';
        }
        field(18; "QA Approved Date"; Date)
        {
            Caption = 'QA Approved Date';
        }
        field(19; "QA Comment"; Text[150])
        {
            Caption = 'QA Comment';
        }
        field(20; "Final Destination"; Text[50])
        {
            Caption = 'Final Destination-Port';
        }
        field(21; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(22; "Bill-to Customer Name"; Text[100])
        {
            Caption = 'Bill-to Customer Name';
        }
        field(23; "Lot No."; Code[250])
        {
            Caption = 'Lot No.';
        }
        field(24; "QC Resource Group No."; Code[20])
        {
            Caption = 'QC Resource Group No.';
        }
        field(25; "Revision No."; Integer)
        {
            Caption = 'Revision No.';
        }
        field(26; "Item Reference Description"; Text[100])
        {
            Caption = 'Item Reference Description';
        }
        field(27; "Sales Order No."; Text[250])
        {
            Caption = 'Sales Order No.';
        }
        field(28; "Item Description Option"; Option)
        {
            Caption = 'Item Description Option';
            OptionMembers = "Product standard","Item Description","Customer Specification";
        }
        field(29; "Sales Order No Text"; Text[1000])
        {
            Caption = 'Sales Order No Text';
        }
        field(30; "Customer Item Reference"; Text[100])
        {
            Caption = 'Customer Item Reference';
        }
        field(31; "Date Calculation(Default)"; Enum "RV Date Calculation")
        {
            Caption = 'Date Calculation (Default)';
        }
        field(32; "Date Calculation (COA Report)"; Enum "RV Date Calculation")
        {
            Caption = 'Date Calculation (COA Report)';
        }
        field(100; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
    }
    keys
    {
        key(PK; "COA No.")
        {
            Clustered = true;
        }
    }
    trigger OnModify()
    var
    begin
        if "QA Status" = "QA Status"::Approved then begin
            if (CurrFieldNo = FieldNo("QA Comment")) or
              (CurrFieldNo = FieldNo("QA Approved Remark")) or
              (CurrFieldNo = FieldNo("Item Description")) or
              (CurrFieldNo = FieldNo("QA Checked Remark")) then
                "Revision No." += 1;
            "Revision No." += 1;
        end;

    end;

    trigger OnDelete()
    var
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
        QAInternalQCResults: Record "RV QA Internal QC Results";
        QAExternalQCResults: Record "RV QA External QC Results";
        QAInyResultLine: Record "RV QA Iny. Result Line";
    begin

        QAShipmentLotNo.Reset();
        QAShipmentLotNo.LockTable();
        QAShipmentLotNo.SetRange("COA No.", Rec."COA No.");
        QAShipmentLotNo.DeleteAll(true);

        QAInternalQCResults.Reset();
        QAInternalQCResults.LockTable();
        QAInternalQCResults.SetRange("COA No.", Rec."COA No.");
        QAInternalQCResults.DeleteAll(true);

        QAExternalQCResults.Reset();
        QAExternalQCResults.LockTable();
        QAExternalQCResults.SetRange("COA No.", Rec."COA No.");
        QAExternalQCResults.DeleteAll(true);

        QAInyResultLine.Reset();
        QAInyResultLine.LockTable();
        QAInyResultLine.SetRange("COA No.", Rec."COA No.");
        QAInyResultLine.DeleteAll(true);

        RecalculatePostedWhseShipmentQAStatus("Order No.", "Line No.", false);
    end;

    var
        ConfirmChangeQst: Label 'Do you want to change %1?';
        RefOrderTypeQA: Enum "RV Ref. Order Type QA";

    procedure ClearHeaderData()
    begin
        "Item No." := '';
        "Lot No." := '';
        "Item Description" := '';
        "Ship-to Customer No." := '';
        "Ship-to Customer Name" := '';
        "Bill-to Customer No." := '';
        "Bill-to Customer Name" := '';
        "Final Destination" := '';
        "Ship-to Code" := '';
        Mark := '';
        "QA Status" := "QA Status"::Analyzing;
        "QA Checked By" := '';
        "QA Approved By" := '';
        "QA Checked Remark" := '';
        "QA Approved Remark" := '';
        Rec."Item Description Option" := Rec."Item Description Option"::"Product standard";
        "Item Reference Description" := '';
        "Customer Item Reference" := '';
        "Sales Order No." := '';
        Clear(Rec."Date Calculation(Default)");
        Clear(Rec."Date Calculation (COA Report)");
    end;

    procedure ClearShipmentLotNo()
    var
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
    begin
        //clear ShipmentLotNo
        QAShipmentLotNo.SetRange("COA No.", "COA No.");
        QAShipmentLotNo.DeleteAll();
    end;

    procedure InitShipmentLotNo()
    var
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
    begin

        QAShipmentLotNo.SetRange("COA No.", "COA No.");
        if QAShipmentLotNo.IsEmpty then begin
            //Init ShipmentLotNo
            QAShipmentLotNo.Init();
            QAShipmentLotNo."COA No." := "COA No.";
            QAShipmentLotNo."COA Lot Line No." := 0;
            if QAShipmentLotNo.Insert() then;
        end;

    end;

    procedure IsQACheckAllowed()
    var
        UserSetup: Record "User Setup";
        TextCheckErr: Label 'You don''t have permission to Check!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Check" then
                Error(TextCheckErr);
        end else
            Error(TextCheckErr);
    end;

    procedure ValidateQACheckedRemark()
    var
        UserSetup: Record "User Setup";
        TextCheckErr: Label 'You don''t have permission to Edit!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Check" then
                Error(TextCheckErr);
        end else
            Error(TextCheckErr);
    end;

    procedure GetItemReferenceDescription()
    var
        ItemReference: Record "Item Reference";
        ErrorMessage: Label 'Item Reference Description is not found for Item No. %1 and Customer No. %2';
    begin
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Rec."Item No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::Customer);
        ItemReference.SetFilter("Reference Type No.", '');
        if ItemReference.FindFirst() then begin
            Rec."Item Reference Description" := ItemReference.Description;
        end else begin
            Rec."Customer Item Reference" := '';
        end;
    end;

    procedure GetCustomerItemReference()
    var
        ItemReference: Record "Item Reference";
        ErrorMessage: Label 'Item Reference Description is not found for Item No. %1 and Customer No. %2';
    begin
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Rec."Item No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::Customer);
        ItemReference.SetRange("Reference Type No.", Rec."Ship-to Customer No.");
        if ItemReference.FindFirst() then begin
            Rec."Customer Item Reference" := ItemReference.Description;
        end else begin
            Rec."Customer Item Reference" := '';
        end;
    end;

    procedure GetDateCalculation()
    var
        CustCOAReportSetting: Record "RV Cust. COA Report Setting";
    begin
        CustCOAReportSetting.Reset();
        CustCOAReportSetting.SetRange("Customer No.", "Ship-to Customer No.");
        CustCOAReportSetting.SetRange("Ship-to Code", "Ship-to Code");
        if CustCOAReportSetting.FindFirst() then begin

            Rec."Date Calculation(Default)" := CustCOAReportSetting."Date Calculation";
            Rec."Date Calculation (COA Report)" := CustCOAReportSetting."Date Calculation";

        end else begin
            CustCOAReportSetting.Reset();
            CustCOAReportSetting.SetRange("Customer No.", "Ship-to Customer No.");
            CustCOAReportSetting.SetFilter("Ship-to Code", '=%1', '');
            if CustCOAReportSetting.FindFirst() then begin

                Rec."Date Calculation(Default)" := CustCOAReportSetting."Date Calculation";
                Rec."Date Calculation (COA Report)" := CustCOAReportSetting."Date Calculation";

            end else begin
                if CustCOAReportSetting.get('', '') then begin //default setting
                    Rec."Date Calculation(Default)" := CustCOAReportSetting."Date Calculation";
                    Rec."Date Calculation (COA Report)" := CustCOAReportSetting."Date Calculation";
                end else begin
                    Error('Please Setup Cust. COA Report Setting.');
                end;
            end;
        end;
    end;

    procedure IsQAApproveAllowed()
    var
        UserSetup: Record "User Setup";
        TextApproveErr: Label 'You don''t have permission to Approve!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Approve" then
                Error(TextApproveErr);
        end else
            Error(TextApproveErr);

        if "QA Checked By" = '' then
            Error('You need to Check before Approve.');
    end;

    procedure ValidateQAApprovedRemark()
    var
        UserSetup: Record "User Setup";
        TextApproveErr: Label 'You don''t have permission to Edit!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Approve" then
                Error(TextApproveErr);
        end else
            Error(TextApproveErr);
    end;

    procedure IsQARejectAllowed()
    var
        UserSetup: Record "User Setup";
        TextRejectErr: Label 'You don''t have permission to Reject!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Reject" then
                Error(TextRejectErr);
        end else
            Error(TextRejectErr);

        if "QA Checked By" = '' then
            Error('You need to Check before Reject.');
    end;

    procedure IsQAReverseAllowed()
    var
        UserSetup: Record "User Setup";
        TextReverseErr: Label 'You don''t have permission to Reverse!';
    begin
        if UserSetup.Get(UserId) then begin
            if not UserSetup."RV_Allow QA Reverse" then
                Error(TextReverseErr);
        end else
            Error(TextReverseErr);

        if "QA Status" in ["QA Status"::Analyzing, "QA Status"::Checked] then
            Error('You can not Reverse, because you need approval or Reject.');
    end;

    procedure CheckRemark_Input()
    var
        UserSetup: Record "User Setup";
        RVQCRemarkInput: Page "RV QC Remark Input";
        RemarkText: array[2] of Text;
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
        QAInternalQCResults: Record "RV QA Internal QC Results";
    begin
        //Page
        Clear(RVQCRemarkInput);
        Clear(RemarkText);
        RemarkText[1] := Rec."QA Checked Remark";// Remark
        RemarkText[2] := 'QA Check Remark'; //Caption       

        RVQCRemarkInput.SetParameter(RemarkText);

        IF RVQCRemarkInput.RUNMODAL = ACTION::OK then begin

            CopyArray(RemarkText, RVQCRemarkInput.GetParameter(), 1, 2);
            "QA Status" := Rec."QA Status"::Checked;
            "QA Checked Remark" := RemarkText[1];// set Remark
            "QA Checked By" := UserId;
            rec."QA Checked Date" := Today;
            Modify();

            QAShipmentLotNo.Reset();
            QAShipmentLotNo.SetRange("COA No.", "COA No.");
            QAShipmentLotNo.ModifyAll("QA Status", "QA Status"::Checked);

            QAInternalQCResults.Reset();
            QAInternalQCResults.SetRange("COA No.", "COA No.");
            QAInternalQCResults.ModifyAll("QC Checked Remark", "QA Checked Remark");
        end;
    end;

    procedure ApprovedRemark_Input()
    var
        UserSetup: Record "User Setup";
        RVQCRemarkInput: Page "RV QC Remark Input";
        RemarkText: array[2] of Text;
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
        QAInternalQCResults: Record "RV QA Internal QC Results";
    begin
        //Page
        Clear(RVQCRemarkInput);
        Clear(RemarkText);
        RemarkText[1] := Rec."QA Approved Remark";// MarkText
        RemarkText[2] := 'QA Approved Remark'; //Caption       

        RVQCRemarkInput.SetParameter(RemarkText);

        IF RVQCRemarkInput.RUNMODAL = ACTION::OK then begin

            CopyArray(RemarkText, RVQCRemarkInput.GetParameter(), 1, 2);
            Rec."QA Status" := Rec."QA Status"::Approved;
            Rec."QA Approved Remark" := RemarkText[1];// set Remark
            rec."QA Approved By" := UserId;
            rec."QA Approved Date" := Today;
            Modify();

            QAShipmentLotNo.Reset();
            QAShipmentLotNo.SetRange("COA No.", "COA No.");
            QAShipmentLotNo.ModifyAll("QA Status", "QA Status"::Approved);

            QAInternalQCResults.Reset();
            QAInternalQCResults.SetRange("COA No.", "COA No.");
            QAInternalQCResults.ModifyAll("QC Approved Remark", "QA Approved Remark");

        end;
    end;

    procedure RecalculatePostedWhseShipmentQAStatus(PostedWhseShipmentNo: Code[20]; PostedWhseShipmentLineNo: Integer; RVQAStatus: Boolean)
    var
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        if PostedWhseShipmentLine.Get(PostedWhseShipmentNo, PostedWhseShipmentLineNo) then begin
            PostedWhseShipmentLine."RV_QA Status" := RVQAStatus;
            PostedWhseShipmentLine.Modify();
        end;
    end;

    procedure SetQAEnable(var UpdateQALineEnable: Boolean; var QACheckEnable: Boolean;
                        var QAApproveEnable: Boolean; var QARejectEnable: Boolean; var SubCOACardEditable: Boolean)
    begin
        CASE Rec."QA Status" OF
            (Rec."QA Status"::Analyzing):
                begin
                    UpdateQALineEnable := true;
                    QACheckEnable := true;
                    QAApproveEnable := false;
                    QARejectEnable := false;

                    SubCOACardEditable := true;
                end;
            (Rec."QA Status"::Checked):
                begin
                    UpdateQALineEnable := false;
                    QACheckEnable := false;
                    QAApproveEnable := true;
                    QARejectEnable := false;

                    SubCOACardEditable := true;
                end;
            (Rec."QA Status"::Approved):
                begin
                    UpdateQALineEnable := false;
                    QACheckEnable := false;
                    QAApproveEnable := false;
                    QARejectEnable := true;

                    SubCOACardEditable := false;
                end;
            (Rec."QA Status"::Rejected):
                begin
                    UpdateQALineEnable := false;
                    QACheckEnable := false;
                    QAApproveEnable := false;
                    QARejectEnable := false;

                    SubCOACardEditable := false;
                end;
        END;

    end;

    procedure ValidateOrderNo()
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        //SalesShipmentLine: Record "Sales Shipment Line";
        PostedWhShipLine: Record "Posted Whse. Shipment Line";
        PostedWhShipHeader: Record "Posted Whse. Shipment Header";
        LotNoInformation: record "Lot No. Information";
        SalesHeader: Record "Sales Header";
        WhShipline: Record "Warehouse Shipment line";
        WhShipHeader: Record "Warehouse Shipment Header";
        //ReservEntry: Record "Reservation Entry";
        //TrackingSpec: Record "Tracking Specification";
        QAShipmentLotNo: Record "RV QA Shipment Lot No.";
        //TempQAShipmentLotNo: Record "RV QA Shipment Lot No." temporary;
        COALotLineNo: Integer;
        ItemLedgEntry: Record "Item Ledger Entry";
        RefOrderTypeQA: Enum "RV Ref. Order Type QA";
        salesLine: Record "Sales line";
        //ReservMgt: Codeunit "Reservation Management";
        UOMMgt: Codeunit "Unit of Measure Management";
        WarehousePackingInfo: Record "RV Warehouse Packing Info.";
        ItemReference: Record "Item Reference";
        i: Integer;
        LotNoList: List of [Code[50]];
        SaleNoList: List of [Code[20]];
        LotNo: Code[50];
        SaleOrderNo: Code[20];
        QCHeader: Record "RV QC Header";

    begin
        clear(Rec."Lot No.");
        clear(Rec."Sales Order No.");
        clear(i);
        clear(LotNoList);
        clear(SaleNoList);
        clear(LotNo);
        clear(SaleOrderNo);

        if Rec."Ref. Order Type QA" = RefOrderTypeQA::"Posted Whse. Shipment" then begin

            //for COA Report
            Rec."Sales Order No Text" := CollectUniqueSalesOrderNo(Rec."Order No.", Rec."Ref. Order Type QA");

            PostedWhShipLine.SetRange("No.", Rec."Order No.");
            //1023-Zhao Begin
            PostedWhShipLine.SetRange("Line No.", Rec."Line No.");

            if PostedWhShipLine.FindFirst() then begin
                Rec."Item No." := PostedWhShipLine."Item No.";
                Rec."Item Description" := PostedWhShipLine.Description;
                SalesShipmentHeader.SetRange("order No.", PostedWhShipLine."Source No.");
                if SalesShipmentHeader.FindFirst() then begin
                    Rec."Ship-to Customer No." := SalesShipmentHeader."Sell-to Customer No.";
                    Rec."Ship-to Customer name" := SalesShipmentHeader."Sell-to Customer name";
                    Rec."Ship-to Code" := SalesShipmentHeader."Ship-to Code";
                    Rec."Bill-to Customer No." := SalesShipmentHeader."Bill-to Customer No.";
                    Rec."Bill-to Customer name" := SalesShipmentHeader."Bill-to name";
                end;

                Rec."Item Description Option" := Rec."Item Description Option"::"Product standard";
                GetItemReferenceDescription();
                GetCustomerItemReference();
                GetDateCalculation();
                /*
                ItemReference.reset;
                ItemReference.SetRange("Item No.", PostedWhShipLine."Item No.");
                ItemReference.SetRange("Reference Type No.", Rec."Ship-to Customer No.");
                ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::Customer);
                if ItemReference.FindFirst() then
                    Rec."Item Reference Description" := ItemReference.Description
                else
                    Rec."Item Reference Description" := '';

                Rec."Customer Item Reference" := Rec."Item Reference Description";
                */

                if PostedWhShipHeader.Get(Rec."Order No.") then
                    Rec."Final Destination" := PostedWhShipHeader."RV_Final Destination";

                //WarehousePackingInfo
                Clear(COALotLineNo);
                WarehousePackingInfo.Reset();
                //WarehousePackingInfo.SetRange("Sales Order No.", PostedWhShipLine."Source No.");//Sales Header No.
                //WarehousePackingInfo.SetRange("SO Line No.", PostedWhShipLine."Source Line No."); //Sales Line No
                WarehousePackingInfo.SetRange("Item No.", PostedWhShipLine."Item No.");
                WarehousePackingInfo.SetRange("Posted Whse. Shipment No.", PostedWhShipLine."No.");
                if WarehousePackingInfo.FindSet() then
                    repeat
                        if not LotNoList.Contains(WarehousePackingInfo."Lot No.") then
                            LotNoList.Add(WarehousePackingInfo."Lot No.");
                        if not SaleNoList.Contains(WarehousePackingInfo."Sales Order No.") then
                            SaleNoList.Add(WarehousePackingInfo."Sales Order No.");
                        COALotLineNo += 10000;
                        QAShipmentLotNo.Init();
                        QAShipmentLotNo."COA No." := Rec."COA No.";
                        QAShipmentLotNo."COA Lot Line No." := COALotLineNo;
                        QAShipmentLotNo."Lot No." := WarehousePackingInfo."Lot No.";
                        QAShipmentLotNo."Sales Order No." := WarehousePackingInfo."Sales Order No.";
                        QAShipmentLotNo."Container No." := WarehousePackingInfo."Container No";
                        QAShipmentLotNo.Quantity := WarehousePackingInfo.Quantity * WarehousePackingInfo."Contents Per Package";
                        QAShipmentLotNo."Qty. (Base)" := WarehousePackingInfo."Quantity";
                        QAShipmentLotNo."Qty. per UOM" := WarehousePackingInfo."Contents Per Package";
                        QAShipmentLotNo."Container No." := WarehousePackingInfo."Container No";
                        QAShipmentLotNo.UOM := WarehousePackingInfo."Contents UOM";
                        QAShipmentLotNo.Comment := WarehousePackingInfo.Comment;
                        //QAShipmentLotNo."Qty. (Base)" := Abs(ItemLedgEntry.Quantity);
                        QCHeader.Reset();
                        QCHeader.SetRange("Item No.", WarehousePackingInfo."Item No.");
                        QCHeader.SetRange("lot No.", WarehousePackingInfo."Lot No.");
                        if QCHeader.FindFirst() then begin
                            QAShipmentLotNo."Expire Date" := QCHeader."Expiration Date";
                            QAShipmentLotNo."Expire Date for COA Report" := QCHeader."Expiration Date";
                            QAShipmentLotNo."Manufacturing Date" := QCHeader."Manufacturing Date";
                        end else begin
                            ItemLedgEntry.Reset();
                            ItemLedgEntry.SetRange("Item No.", WarehousePackingInfo."Item No.");
                            ItemLedgEntry.SetRange("Lot No.", WarehousePackingInfo."Lot No.");
                            If ItemLedgEntry.FindFirst() then begin
                                QAShipmentLotNo."Expire Date" := ItemLedgEntry."Expiration Date";
                                QAShipmentLotNo."Expire Date for COA Report" := ItemLedgEntry."Expiration Date";
                            end;
                            LotNoInformation.Reset();
                            LotNoInformation.SetRange("Item No.", WarehousePackingInfo."Item No.");
                            LotNoInformation.SetRange("Lot No.", WarehousePackingInfo."Lot No.");
                            if LotNoInformation.FindFirst() then begin
                                QAShipmentLotNo."Manufacturing Date" := LotNoInformation."RV_Manufacture Date";
                            end;
                        end;
                        QAShipmentLotNo.INSERT();
                    until WarehousePackingInfo.Next() = 0;
            end;

        end else if Rec."Ref. Order Type QA" = RefOrderTypeQA::"Warehouse Shipment" then begin

            //for COA Report
            Rec."Sales Order No Text" := CollectUniqueSalesOrderNo(Rec."Order No.", Rec."Ref. Order Type QA");

            WhShipline.Reset();
            WhShipline.SetRange("No.", Rec."Order No.");
            WhShipline.SetRange("Line No.", Rec."Line No.");

            if WhShipline.FindFirst() then begin
                Rec."Item No." := WhShipline."Item No.";
                Rec."Item Description" := WhShipline.Description;

                if SalesHeader.get(SalesHeader."Document Type"::Order, WhShipline."Source No.") then begin
                    Rec."Ship-to Customer No." := SalesHeader."Sell-to Customer No.";
                    Rec."Ship-to Customer name" := SalesHeader."Sell-to Customer name";
                    Rec."Ship-to Code" := SalesHeader."Ship-to Code";
                    Rec."Bill-to Customer No." := SalesHeader."Bill-to Customer No.";
                    Rec."Bill-to Customer name" := SalesHeader."Bill-to name";
                end;

                Rec."Item Description Option" := Rec."Item Description Option"::"Product standard";
                GetItemReferenceDescription();
                GetCustomerItemReference();
                GetDateCalculation();
                /*
                ItemReference.reset;
                ItemReference.SetRange("Item No.", WhShipline."Item No.");
                ItemReference.SetRange("Reference Type No.", Rec."Ship-to Customer No.");
                ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::Customer);
                if ItemReference.FindFirst() then
                    Rec."Item Reference Description" := ItemReference.Description
                else
                    Rec."Item Reference Description" := '';

                Rec."Customer Item Reference" := Rec."Item Reference Description";
                */

                if WhShipHeader.Get(Rec."Order No.") then
                    Rec."Final Destination" := WhShipHeader."RV_Final Destination";

                Clear(COALotLineNo);
                SalesLine.Reset();
                SalesLine.SetRange("Document No.", WhShipline."Source No.");
                SalesLine.SetRange("Line No.", WhShipline."Source Line No.");
                SalesLine.SetRange("No.", WhShipline."Item No.");
                if SalesLine.FindFirst() then;

                WarehousePackingInfo.Reset();
                //WarehousePackingInfo.SetRange("Sales Order No.", WhShipline."Source No.");//Sales Header No.
                //WarehousePackingInfo.SetRange("SO Line No.", WhShipline."Source Line No."); //Sales Line No
                WarehousePackingInfo.SetRange("Warehouse Shipment No.", WhShipline."No.");
                WarehousePackingInfo.SetRange("Item No.", WhShipline."Item No.");
                if WarehousePackingInfo.FindSet() then
                    repeat
                        COALotLineNo += 10000;
                        QAShipmentLotNo.Init();
                        QAShipmentLotNo."COA No." := Rec."COA No.";
                        QAShipmentLotNo."COA Lot Line No." := COALotLineNo;

                        QAShipmentLotNo."Lot No." := WarehousePackingInfo."Lot No.";

                        //Collect unique Lot
                        if not LotNoList.Contains(WarehousePackingInfo."Lot No.") then
                            LotNoList.Add(WarehousePackingInfo."Lot No.");
                        if not SaleNoList.Contains(WarehousePackingInfo."Sales Order No.") then
                            SaleNoList.Add(WarehousePackingInfo."Sales Order No.");
                        QAShipmentLotNo."Sales Order No." := WarehousePackingInfo."Sales Order No.";

                        QAShipmentLotNo.Quantity := WarehousePackingInfo.Quantity * WarehousePackingInfo."Contents Per Package";
                        QAShipmentLotNo."Qty. (Base)" := WarehousePackingInfo."Quantity";
                        QAShipmentLotNo."Qty. per UOM" := WarehousePackingInfo."Contents Per Package";
                        QAShipmentLotNo."Container No." := WarehousePackingInfo."Container No";
                        QAShipmentLotNo.UOM := WarehousePackingInfo."Contents UOM";
                        QAShipmentLotNo.Comment := WarehousePackingInfo.Comment;

                        //QAShipmentLotNo."Qty. (Base)" := -ReservEntry."Quantity (Base)";
                        QCHeader.Reset();
                        QCHeader.SetRange("Item No.", WarehousePackingInfo."Item No.");
                        QCHeader.SetRange("lot No.", WarehousePackingInfo."Lot No.");
                        //ItemLedgEntry.SetFilter(Quantity, '>%1', 0);
                        if QCHeader.FindFirst() then begin
                            QAShipmentLotNo."Expire Date" := QCHeader."Expiration Date";
                            QAShipmentLotNo."Expire Date for COA Report" := QCHeader."Expiration Date";
                            QAShipmentLotNo."Manufacturing Date" := QCHeader."Manufacturing Date";
                        end else begin
                            ItemLedgEntry.Reset();
                            ItemLedgEntry.SetRange("Item No.", WarehousePackingInfo."Item No.");
                            ItemLedgEntry.SetRange("Lot No.", WarehousePackingInfo."Lot No.");
                            If ItemLedgEntry.FindFirst() then begin
                                QAShipmentLotNo."Expire Date" := ItemLedgEntry."Expiration Date";
                                QAShipmentLotNo."Expire Date for COA Report" := ItemLedgEntry."Expiration Date";
                            end;
                            LotNoInformation.Reset();
                            LotNoInformation.SetRange("Item No.", WarehousePackingInfo."Item No.");
                            LotNoInformation.SetRange("Lot No.", WarehousePackingInfo."Lot No.");
                            if LotNoInformation.FindFirst() then begin
                                QAShipmentLotNo."Manufacturing Date" := LotNoInformation."RV_Manufacture Date";
                            end;
                        end;

                        QAShipmentLotNo.Insert();
                    until WarehousePackingInfo.Next() = 0;
            end;
        end;
        rec."Lot No." := '';
        foreach LotNo in LotNoList do begin
            i += 1;
            if i = 1 then
                rec."Lot No." := LotNo
            else
                rec."Lot No." += ',' + LotNo;
        end;
        Clear(i);
        rec."Sales Order No." := '';
        foreach SaleOrderNo in SaleNoList do begin
            i += 1;
            if i = 1 then
                rec."Sales Order No." := SaleOrderNo
            else
                rec."Sales Order No." += ',' + SaleOrderNo;
        end;
        Rec.Modify();
    end;

    procedure CollectUniqueSalesOrderNo(ParNO: Code[20]; RefOrderTypeQA: Enum "RV Ref. Order Type QA") SalesOrderNoText: Text
    var
        //QAShipmentLotNo: Record "RV QA Shipment Lot No.";
        PostedWhShipLine: Record "Posted Whse. Shipment Line";
        WhShipline: Record "Warehouse Shipment line";
        SalesOrderNoList: List of [Code[20]];
        SONo: Code[20];
        i: Integer;
    begin
        Clear(SalesOrderNoList);
        if RefOrderTypeQA = RefOrderTypeQA::"Posted Whse. Shipment" then begin
            PostedWhShipLine.SetRange("No.", ParNO);
            if PostedWhShipLine.FindSet() then
                repeat
                    //Collect unique entries
                    if not SalesOrderNoList.Contains(PostedWhShipLine."Source No.") then
                        SalesOrderNoList.Add(PostedWhShipLine."Source No.");
                until PostedWhShipLine.Next() = 0;
        end else if RefOrderTypeQA = RefOrderTypeQA::"Warehouse Shipment" then begin
            WhShipline.SetRange("No.", ParNO);
            if WhShipline.FindSet() then
                repeat
                    //Collect unique entries
                    if not SalesOrderNoList.Contains(WhShipline."Source No.") then
                        SalesOrderNoList.Add(WhShipline."Source No.");
                until WhShipline.Next() = 0;
        end;

        //Read and show each enique Customer No.
        foreach SONo in SalesOrderNoList do begin
            i += 1;
            if i = 1 then
                SalesOrderNoText := SONo
            else
                SalesOrderNoText += '/' + SONo;
        end;
    end;
}