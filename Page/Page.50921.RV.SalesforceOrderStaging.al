/// <summary>
/// Page RV Salesforce Order Staging (ID 50921).
/// FDD004 2026/11/07: New. (Shawn)
/// </summary>
page 50921 "RV Salesforce Order Staging"
{
    ApplicationArea = All;
    Caption = 'Salesforce Order Staging';
    PageType = List;
    SourceTable = "RV Salesforce Order Staging";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Interface Date and Time"; Rec."Interface Date and Time")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Interface Date and Time field.', Comment = '%';
                }
                field("Action Type"; Rec."Action Type")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Action Type field.', Comment = '%';
                }
                field("PCN No."; Rec."PCN No.")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the PCN No. field.', Comment = '%';
                }
                field("Order Date"; Rec."Order Date")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Order Date field.', Comment = '%';
                }
                field("Bill Invoice to(Code)"; Rec."Bill Invoice to(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Bill Invoice to(Code) field.', Comment = '%';
                }
                field("Bill Invoice to"; Rec."Bill Invoice to")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Bill Invoice to field.', Comment = '%';
                }
                field("Sales Company"; Rec."Sales Company")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Sales Company field.', Comment = '%';
                }
                field("End Customer / Ship to(Code)"; Rec."End Customer / Ship to(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the End Customer / Ship to(Code) field.', Comment = '%';
                }
                field("End Customer / Ship to"; Rec."End Customer / Ship to")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the End Customer / Ship to field.', Comment = '%';
                }
                field("Customer Code"; Rec."Customer Code")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Customer Code field.', Comment = '%';
                }
                field(Customer; Rec.Customer)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Customer field.', Comment = '%';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                }
                field("ETA(Request)"; Rec."ETA(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the ETA(Request) field.', Comment = '%';
                }
                field("ETD(Request)"; Rec."ETD(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the ETD(Request) field.', Comment = '%';
                }
                field("Trade Term(Incoterms)"; Rec."Trade Term(Incoterms)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Trade Term(Incoterms) field.', Comment = '%';
                }
                field(Incoterms; Rec.Incoterms)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Incoterms field.', Comment = '%';
                }
                field(Transportation; Rec.Transportation)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Transportation field.', Comment = '%';
                }
                field("Product Code1"; Rec."Product Code1")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Product Code1 field.', Comment = '%';
                }
                field("Product Name1"; Rec."Product Name1")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Product Name1 field.', Comment = '%';
                }
                field("Qty1(kg)"; Rec."Qty1(kg)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Qty1(kg) field.', Comment = '%';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.', Comment = '%';
                }
                field("Unit Price1(per kg)"; Rec."Unit Price1(per kg)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Unit Price1(per kg) field.', Comment = '%';
                }
                field(Remarks; txtRemarks)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Remarks field.', Comment = '%';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        rec.SetRemarks(txtRemarks);
                    end;
                }
                field("Destination(Shipment to)"; Rec."Destination(Shipment to)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Destination(Shipment to) field.', Comment = '%';
                }
                field("Destination(Pick List)"; Rec."Destination(Pick List)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Destination(Pick List) field.', Comment = '%';
                }
                field("Payment Terms"; Rec."Payment Terms(Payment Condit.)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Payment Terms field.', Comment = '%';
                }
                field("Price Type"; Rec."Price Type")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Price Type field.', Comment = '%';
                }
                field(Palletize; Rec.Palletize)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Palletize field.', Comment = '%';
                }
                field(SST; Rec.SST)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the SST field.', Comment = '%';
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Port of Loading field.', Comment = '%';
                }
                field("Shipment(Request)"; Rec."Shipment(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Shipment(Request) field.', Comment = '%';
                }
                field("Consignee(Code)"; Rec."Consignee(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Consignee(Code) field.', Comment = '%';
                }
                field(Consignee; Rec.Consignee)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Consignee field.', Comment = '%';
                }
                field("EndUser(Code)"; Rec."EndUser(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the EndUser(Code) field.', Comment = '%';
                }
                field(EndUser; Rec.EndUser)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the EndUser field.', Comment = '%';
                }
                field("Request Documents"; Rec."Request Documents")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Request Documents field.', Comment = '%';
                }
                field("Sales Contact Note"; txtSalesContactNote)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Sales Contact Note field.', Comment = '%';
                    MultiLine = true;
                    trigger OnValidate()
                    begin
                        rec.SetSalesContactNote(txtSalesContactNote);
                    end;
                }
                field(Destination; Rec.Destination)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Destination field.', Comment = '%';
                }
                field("Sales Rep"; Rec."Sales Rep")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Sales Rep field.', Comment = '%';
                }
                field("Sales Rep(TEXT)"; Rec."Sales Rep(TEXT)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Sales Rep(TEXT) field.', Comment = '%';
                }
                field("Order PIC"; Rec."Order PIC")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Order PIC field.', Comment = '%';
                }
                field("Order PIC(TEXT)"; Rec."Order PIC(TEXT)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Order PIC(TEXT) field.', Comment = '%';
                }
                field("CR No."; Rec."CR No.")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the CR No. field.', Comment = '%';
                }
                field("After ETD(Request)"; Rec."After ETD(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After ETD(Request) field.', Comment = '%';
                }
                field("After ETA(Request)"; Rec."After ETA(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After ETA(Request) field.', Comment = '%';
                }
                field("After Customer(Code)"; Rec."After Customer(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Customer(Code) field.', Comment = '%';
                }
                field("After Customer"; Rec."After Customer")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Customer field.', Comment = '%';
                }
                field("After Consignee(Code)"; Rec."After Consignee(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Consignee(Code) field.', Comment = '%';
                }
                field("After Consignee"; Rec."After Consignee")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Consignee field.', Comment = '%';
                }
                field("After Enduser(Code)"; Rec."After Enduser(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Enduser(Code) field.', Comment = '%';
                }
                field("After Enduser"; Rec."After Enduser")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Enduser field.', Comment = '%';
                }
                field("After Product Name1(Code)"; Rec."After Product Name1(Code)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Product Name1(Code) field.', Comment = '%';
                }
                field("After Product Name1"; Rec."After Product Name1")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Product Name1 field.', Comment = '%';
                }
                field("After Destination(Shipment to)"; Rec."After Destination(Shipment to)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Destination(Shipment to) field.', Comment = '%';
                }
                field("After Destination"; Rec."After Destination")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Destination field.', Comment = '%';
                }
                field("After Port of Loading"; Rec."After Port of Loading")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Port of Loading field.', Comment = '%';
                }
                field("After Destination(Pick List)"; Rec."After Destination(Pick List)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Destination(Pick List) field.', Comment = '%';
                }
                field("After Currency Code"; Rec."After Currency Code")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Currency Code field.', Comment = '%';
                }
                field("After Unit Price1"; Rec."After Unit Price1")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Unit Price1 field.', Comment = '%';
                }
                field("After Qty1(kg)"; Rec."After Qty1(kg)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Qty1(kg) field.', Comment = '%';
                }
                field("After Transportation"; Rec."After Transportation")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Transportation field.', Comment = '%';
                }
                field("After Incoterms"; Rec."After Incoterms")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Incoterms field.', Comment = '%';
                }
                field("After Trade Term(Incoterms)"; Rec."After Trade Term(Incoterms)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Trade Term(Incoterms) field.', Comment = '%';
                }
                field("After Request Documents"; Rec."After Request Documents")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Request Documents field.', Comment = '%';
                }
                field("After Remarks"; txtAfterRemarks)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Remarks field.', Comment = '%';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        rec.SetAfterRemarks(txtAfterRemarks);
                    end;
                }
                field("After Shipment(Request)"; Rec."After Shipment(Request)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Shipment(Request) field.', Comment = '%';
                }
                field("After Sales Rep"; Rec."After Sales Rep")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Sales Rep field.', Comment = '%';
                }
                field("After Sales Rep(TEXT)"; Rec."After Sales Rep(TEXT)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Sales Rep(TEXT) field.', Comment = '%';
                }
                field("After Order PIC"; Rec."After Order PIC")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Order PIC field.', Comment = '%';
                }
                field("After Order PIC(TEXT)"; Rec."After Order PIC(TEXT)")
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the After Order PIC(TEXT) field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    Editable = IsRowEditable;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Process")
            {
                Caption = 'Process';
                ApplicationArea = All;
                Image = NewSparkle;

                trigger OnAction()
                var
                    SFMgt: Codeunit "RV Salesforce Order Mgt";
                    ProcessQst: Label 'Are you sure to process all data to Transaction?';
                    ProcessOkMsg: Label 'Process finished.';
                begin

                    if not Confirm(ProcessQst) then
                        exit;

                    SFMgt.SendtoTrans();

                    Message(ProcessOkMsg);

                end;
            }
        }

        area(Promoted)
        {
            actionref("Process_Promoted"; "Process")
            {
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Status := Rec.Status::Interfaced;
    end;

    trigger OnAfterGetRecord()
    var
        InStr: InStream;
    begin
        txtRemarks := Rec.GetRemarks();
        txtAfterRemarks := Rec.GetAfterRemarks();
        txtSalesContactNote := Rec.GetSalesContactNote();

        IsRowEditable := not (Rec.Status = Rec.Status::Processed);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsRowEditable := not (Rec.Status = Rec.Status::Processed);
    end;


    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(txtRemarks);
        clear(txtAfterRemarks);
        clear(txtSalesContactNote);
    end;

    var
        txtRemarks: Text;
        txtAfterRemarks: Text;
        txtSalesContactNote: Text;
        IsRowEditable: Boolean;
}
