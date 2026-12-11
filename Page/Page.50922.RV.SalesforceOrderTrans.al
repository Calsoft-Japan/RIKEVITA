/// <summary>
/// Page RV Salesforce Order Trans. (ID 50922).
/// FDD004 2026/11/07: New. (Shawn)
/// </summary>
page 50922 "RV Salesforce Order Trans."
{
    ApplicationArea = All;
    Caption = 'Salesforce Order Transaction';
    PageType = List;
    SourceTable = "RV Salesforce Order Trans.";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Editable = false;
                }
                field("Staging Entry No."; Rec."Staging Entry No.")
                {
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Editable = IsRowEditable;
                }
                field("Action Type"; Rec."Action Type")
                {
                    Editable = IsRowEditable;
                }
                field("Order No."; Rec."Order No.")
                {
                    Editable = IsRowEditable;
                }
                field("CR No."; Rec."CR No.")
                {
                    Editable = IsRowEditable;
                }
                field("Order Date"; Rec."Order Date")
                {
                    Editable = IsRowEditable;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    Editable = IsRowEditable;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Editable = IsRowEditable;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    Editable = IsRowEditable;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Editable = IsRowEditable;
                }
                field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                {
                    Editable = IsRowEditable;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    Editable = IsRowEditable;
                }
                field("Ship-to Customer Name"; Rec."Ship-to Customer Name")
                {
                    Editable = IsRowEditable;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = IsRowEditable;
                }
                field("ETA"; Rec."ETA")
                {
                    Editable = IsRowEditable;
                }
                field("ETD"; Rec."ETD")
                {
                    Editable = IsRowEditable;
                }
                field("RVM PIC"; Rec."RVM PIC")
                {
                    Editable = IsRowEditable;
                }
                field("Sales Office Sales Rep"; Rec."Sales Office Sales Rep")
                {
                    Editable = IsRowEditable;
                }
                field("Salesforce Remarks"; Rec."Salesforce Remarks")
                {
                    Editable = IsRowEditable;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = IsRowEditable;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = IsRowEditable;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Editable = IsRowEditable;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = IsRowEditable;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Editable = IsRowEditable;
                }
                field("Status"; Rec."Status")
                {
                    //Editable = IsRowEditable;

                    trigger OnValidate()
                    begin
                        if (xRec.Status <> Enum::"RV Salesforce Trans Status"::"Process Error")
                            or (Rec.Status <> Enum::"RV Salesforce Trans Status"::Interfaced) then begin
                            Error('This status can''t be changed.');
                        end;
                    end;
                }
                field("Error Message"; Rec."Error Message")
                {
                    Editable = false;
                }

            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Carry Out")
            {
                Caption = 'Carry Out';
                ApplicationArea = All;
                Image = NewSparkle;

                trigger OnAction()
                var
                    SFMgt: Codeunit "RV Salesforce Order Mgt";
                    ProcessQst: Label 'Are you sure to process all data to Sales Order?';
                    ProcessOkMsg: Label 'Process finished.';
                begin

                    if not Confirm(ProcessQst) then
                        exit;

                    SFMgt.Carryout();

                    Message(ProcessOkMsg);

                end;
            }

            action("Show Document")
            {
                Caption = 'Show Document';
                ApplicationArea = All;
                Image = View;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    PageManagement: Codeunit "Page Management";
                begin
                    if SalesHeader.Get(SalesHeader."Document Type"::Order, Rec."Order No.") then begin
                        PageManagement.PageRun(SalesHeader);
                    end else begin
                        Message('No Sales Order found!');
                    end;
                end;
            }
        }

        area(Promoted)
        {
            actionref("CarryOut_Promoted"; "Carry Out")
            {
            }
            actionref("ShowDoc_Promoted"; "Show Document")
            {
            }
        }

    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Status := Rec.Status::Interfaced;
    end;

    trigger OnAfterGetRecord()
    begin
        IsRowEditable := not (Rec.Status = Rec.Status::Processed);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsRowEditable := not (Rec.Status = Rec.Status::Processed);
    end;

    var
        IsRowEditable: Boolean;
}
