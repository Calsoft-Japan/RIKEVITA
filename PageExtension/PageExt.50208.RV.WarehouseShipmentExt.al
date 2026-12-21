/// <summary>
/// PageExtension RV Warehouse Shipment (ID 50208) extends "Warehouse Shipment"
/// FDD019 2026/04/21: New. (Bobby.ji)
/// New requirements 2026/11/27: Add ACR tab and fields under the ACR tab. (Bobby.ji)
/// </summary>
pageextension 50208 "RV WarehouseShipmentExt" extends "Warehouse Shipment"
{
    layout
    {
        addafter(Shipping)//FDD019
        {
            group(Consignee)
            {
                Caption = 'Consignee';
                field("Consignee Name"; Rec."RV_Consignee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee Name';
                    Description = 'FDD019';
                }
                field("Consignee Address"; Rec."RV_Consignee Address")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee Address';
                    Description = 'FDD019';
                }
                field("Consignee Address 2"; Rec."RV_Consignee Address 2")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee Address 2';
                    Description = 'FDD019';
                }
                field("Consignee City"; Rec."RV_Consignee City")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee City';
                    Description = 'FDD019';
                }
                field("Consignee Post Code"; Rec."RV_Consignee Post Code")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee Post Code';
                    Description = 'FDD019';
                }
                field("Consignee Country/Region"; Rec."RV_Consignee Country/Region")
                {
                    ApplicationArea = All;
                    Caption = 'Consignee Country/Region';
                    Description = 'FDD019';
                }
            }
            group(ACR)// New requirements
            {
                Caption = 'ACR';
                field("Additional Label Requirement"; Rec."RV_AdditionalLabelRequirement")
                {
                    ApplicationArea = All;
                    Caption = 'Additional Label Requirement';
                    MultiLine = true;
                }
                field("Palletize Type"; Rec."RV_Palletize Type")
                {
                    ApplicationArea = All;
                    Caption = 'Palletize Type';
                }
                field("No. of Pallet"; Rec."RV_No. of Pallet")
                {
                    ApplicationArea = All;
                    Caption = 'No. of Pallet';
                }
                field("MAFAS"; Rec."RV_MAFAS")
                {
                    ApplicationArea = All;
                    Caption = 'MAFAS';
                }
                field("Wooden Frame"; Rec."RV_Wooden Frame")
                {
                    ApplicationArea = All;
                    Caption = 'Wooden Frame';
                }
                field("Additional Request Based On SI"; Rec."RV_AdditionalRequestBasedOnSI")
                {
                    ApplicationArea = All;
                    Caption = 'Additional Request Based On SI';
                    MultiLine = true;
                }
                field("Fresh Lot No."; Rec."RV_Fresh Lot No.")
                {
                    ApplicationArea = All;
                    Caption = 'Fresh Lot No.';
                }
                field("Maximum Lot No."; Rec."RV_Maximum Lot No.")
                {
                    ApplicationArea = All;
                    Caption = 'Maximum Lot No.';
                }
                field("AFAS"; Rec."RV_AFAS")
                {
                    ApplicationArea = All;
                    Caption = 'AFAS';
                }
                field("Container Fumigation"; Rec."RV_Container Fumigation")
                {
                    ApplicationArea = All;
                    Caption = 'Container Fumigation';
                }
                field("Plastic Wall (Reefer)"; Rec."RV_Plastic Wall (Reefer)")
                {
                    ApplicationArea = All;
                    Caption = 'Plastic Wall (Reefer)';
                }
                field("Container Liner (Blanket)"; Rec."RV_Container Liner (Blanket)")
                {
                    ApplicationArea = All;
                    Caption = 'Container Liner (Blanket)';
                }
                field("Drawback"; Rec."RV_Drawback")
                {
                    ApplicationArea = All;
                    Caption = 'Drawback';
                }
            }
        }
    }
    actions
    {
        addbefore("Delete Qty. to Ship")
        {
            action("CreatePackingInfo")
            {
                Caption = 'Create Packing Info';
                Image = ViewPage;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    PackingInfo.Reset();
                    PackingInfo.SetRange("Warehouse Shipment No.", Rec."No.");
                    if not PackingInfo.FindFirst() then begin
                        if Confirm('Do you want to create or updating the packing information for the warehouse order?', false) then begin
                            CreatePackingInfo();
                            PAGE.Run(PAGE::"Warehouse Packing Info", PackingInfo);
                        end;
                    end else begin
                        PAGE.Run(PAGE::"Warehouse Packing Info", PackingInfo);
                    end;

                end;
            }
            action("PrePackingList")
            {
                Caption = 'Proforma Packing List';
                Image = Report;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ReportRec: Record "Warehouse Shipment Header";
                begin
                    ReportRec.Reset();
                    ReportRec.SetRange("No.", Rec."No.");
                    Report.Run(50201, TRUE, FALSE, ReportRec);
                end;
            }
        }
        addafter("Category_Qty. to Ship")
        {
            actionref("CreatePackingInfo_Promoted"; "CreatePackingInfo")
            {
            }
            actionref("PrePackingList_Promoted"; "PrePackingList")
            {
            }
        }
    }
    var
        TempSourceNo: Code[20];
        TempSourceLineNo: Integer;
        TempItemNo: Code[20];
        TempQtyToShip: Decimal;
        TempQtyPerUOM: Decimal;
        TempUOM: Code[10];
        PackingInfo: Record "RV Warehouse Packing Info.";
        RikevitaSetup: Record "RV RIKEVITA Setup";

    local procedure CreatePackingInfo()
    var
        //PackingInfo: Record "RV Warehouse Packing Info.";
        WhseShpgHeader: Record "Warehouse Shipment Header";
        WshpLine: Record "Warehouse Shipment Line";
        WarehousePackingInfo: Page "Warehouse Packing Info";

        PackingInfo: Record "RV Warehouse Packing Info.";
    begin
        TempSourceNo := '';
        TempSourceLineNo := 0;
        TempItemNo := '';
        TempUOM := '';
        TempQtyPerUOM := 0;
        TempQtyToShip := 0;
        if not WhseShpgHeader.Get(Rec."No.") then
            exit;

        WshpLine.Reset();
        WshpLine.SetRange("No.", WhseShpgHeader."No.");
        WshpLine.SetCurrentKey("Source No.", "Source Line No.");
        if WshpLine.FindSet() then begin
            repeat
                if (WshpLine."Source No." <> TempSourceNo) or (WshpLine."Source Line No." <> TempSourceLineNo) then begin

                    if TempSourceNo <> '' then begin
                        InsertPackingInfo(Rec, WshpLine);
                    end;
                    TempSourceNo := WshpLine."Source No.";
                    TempSourceLineNo := WshpLine."Source Line No.";
                    TempItemNo := WshpLine."Item No.";
                    TempUOM := WshpLine."Unit of Measure Code";
                    TempQtyPerUOM := WshpLine."Qty. per Unit of Measure";
                    TempQtyToShip := 0;
                end;

                TempQtyToShip += WshpLine."Qty. to Ship";

            until WshpLine.Next() = 0;
            if TempSourceNo <> '' then begin
                InsertPackingInfo(Rec, WshpLine);
            end;

        end;
    end;

    procedure InsertPackingInfo(WhseShpgHeader: Record "Warehouse Shipment Header"; WshpLine: Record "Warehouse Shipment Line")
    var
        SOHeader: Record "Sales Header";//FDD005
        PackingInfo: Record "RV Warehouse Packing Info.";
        ReservationEntry: Record "Reservation Entry";
        AItemUnitofMeasure: Record "Item Unit of Measure";
        BItemUnitofMeasure: Record "Item Unit of Measure";
        CItemUnitofMeasure: Record "Item Unit of Measure";
        RecItem: Record Item;
        LineNo: Integer;
        TempLotNo: Code[50];
        TempQuantity: Decimal;
        TempLotQuantity: Decimal;
    begin
        LineNo := 10000;
        ReservationEntry.Reset();
        ReservationEntry.SetRange("Source ID", TempSourceNo);
        ReservationEntry.SetRange("Source Ref. No.", TempSourceLineNo);
        ReservationEntry.SetRange("Item No.", TempItemNo);
        //ReservationEntry.SetRange("Location Code", WhseShpgHeader."Location Code");
        ReservationEntry.SetCurrentKey("Lot No.");

        if ReservationEntry.FindSet() then begin
            TempLotNo := '';
            TempQuantity := 0;
            TempLotQuantity := 0;

            RecItem.Get(TempItemNo);
            AItemUnitofMeasure.Get(TempItemNo, TempUOM);
            if RecItem."RV_Supp. Unit of Measure Code" <> '' then begin
                BItemUnitofMeasure.Get(TempItemNo, RecItem."RV_Supp. Unit of Measure Code");
            end else begin
                Error(StrSubstNo('The Supp. Unit of Measure Code in Item(%1) cannot be empty.'), TempItemNo);
            end;
            if not CItemUnitofMeasure.Get(TempItemNo, RikevitaSetup."KG Unit Code") then begin
                CItemUnitofMeasure.Get(TempItemNo, RecItem."RV_Supp. Unit of Measure Code");
            end;

            //FDD005
            SOHeader.Reset();
            SOHeader.SetRange("Document Type", "Sales Document Type"::Order);
            SOHeader.SetRange("No.", TempSourceNo);
            if SOHeader.FindSet() then;
            //FDD005
            repeat
                if (ReservationEntry."Lot No." <> TempLotNo) and (TempLotNo <> '') then begin
                    PackingInfo.Init();
                    PackingInfo."Warehouse Shipment No." := WhseShpgHeader."No.";
                    PackingInfo."Sales Order No." := TempSourceNo;
                    PackingInfo."SO Line No." := TempSourceLineNo;
                    PackingInfo."Item No." := TempItemNo;
                    PackingInfo."Lot No." := TempLotNo;
                    //PackingInfo."Container No" := ReservationEntry."RV_Container No.";
                    PackingInfo.Quantity := TempQuantity;//Abs(ReservationEntry."Quantity (Base)");
                    PackingInfo."Lot Quantity" := TempLotQuantity;//Abs(ReservationEntry."Quantity (Base)");
                                                                  //PackingInfo.Validate("No. of Packages", TempQtyToShip * TempQtyPerUOM);

                    PackingInfo."External Document No." := SOHeader."External Document No.";//FDD005
                    PackingInfo."Sell-to Customer No." := SOHeader."Sell-to Customer No.";//FDD005
                    PackingInfo."Qty. per Unit of Measure" := ReservationEntry."Qty. per Unit of Measure";//FDD005
                    PackingInfo."Quantity (KG)" := Abs(TempQuantity / ReservationEntry."Qty. per Unit of Measure");//FDD005

                    PackingInfo."Contents Per Package" := BItemUnitofMeasure."Qty. per Unit of Measure" / AItemUnitofMeasure."Qty. per Unit of Measure";
                    PackingInfo.Validate("No. of Packages", PackingInfo."Quantity (KG)" / PackingInfo."Contents Per Package");
                    PackingInfo."Contents UOM" := RikevitaSetup."KG Unit Code";
                    PackingInfo."Net Weight" := PackingInfo."Quantity (KG)" * AItemUnitofMeasure."Qty. per Unit of Measure" / CItemUnitofMeasure."Qty. per Unit of Measure";//TempQtyToShip;
                    PackingInfo."Gross Weight UOM" := RikevitaSetup."KG Unit Code";
                    PackingInfo."Line No." := LineNo;

                    PackingInfo.Insert();
                    LineNo += 10000;

                    TempQuantity := 0;
                    TempLotQuantity := 0;
                end;
                TempLotNo := ReservationEntry."Lot No.";
                TempQuantity += Abs(ReservationEntry."Quantity (Base)");
                TempLotQuantity += Abs(ReservationEntry."Quantity (Base)");
            until ReservationEntry.Next() = 0;

            if TempLotNo <> '' then begin
                PackingInfo.Init();
                PackingInfo."Warehouse Shipment No." := WhseShpgHeader."No.";
                PackingInfo."Sales Order No." := TempSourceNo;
                PackingInfo."SO Line No." := TempSourceLineNo;
                PackingInfo."Item No." := TempItemNo;
                PackingInfo."Lot No." := TempLotNo;
                PackingInfo.Quantity := TempQuantity;
                PackingInfo."Lot Quantity" := TempLotQuantity;
                //PackingInfo.Validate("No. of Packages", TempQtyToShip * TempQtyPerUOM);

                PackingInfo."External Document No." := SOHeader."External Document No.";//FDD005
                PackingInfo."Sell-to Customer No." := SOHeader."Sell-to Customer No.";//FDD005
                PackingInfo."Qty. per Unit of Measure" := ReservationEntry."Qty. per Unit of Measure";//FDD005
                PackingInfo."Quantity (KG)" := Abs(TempQuantity / ReservationEntry."Qty. per Unit of Measure");//FDD005

                PackingInfo."Contents Per Package" := BItemUnitofMeasure."Qty. per Unit of Measure" / AItemUnitofMeasure."Qty. per Unit of Measure";
                PackingInfo.Validate("No. of Packages", PackingInfo."Quantity (KG)" / PackingInfo."Contents Per Package");
                PackingInfo."Contents UOM" := RikevitaSetup."KG Unit Code";
                PackingInfo."Net Weight" := PackingInfo."Quantity (KG)" * AItemUnitofMeasure."Qty. per Unit of Measure" / CItemUnitofMeasure."Qty. per Unit of Measure";//TempQtyToShip;
                PackingInfo."Gross Weight UOM" := RikevitaSetup."KG Unit Code";
                PackingInfo."Line No." := LineNo;
                PackingInfo.Insert();
                LineNo += 10000;

            end;
        end;
    end;

    trigger OnOpenPage()
    begin
        RikevitaSetup.Get();
    end;
}


