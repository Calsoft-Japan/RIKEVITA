/// <summary>
/// report RV Payment Voucher (ID 50102) 
/// FDD016 2026/04/22: New. (Liuyang)
/// </summary>
report 50102 "RV Payment Voucher"
{
    ApplicationArea = All;
    Caption = 'RV Payment Voucher';
    UsageCategory = ReportsAndAnalysis;
    //DefaultLayout = RDLC;
    //RDLCLayout = '.\ReportLayout\RV_PaymentVoucher.rdlc';
    DefaultRenderingLayout = "RV_PaymentVoucher.rdlc";
    dataset
    {
        dataitem(GenJnlLine; "Gen. Journal Line")
        {
            DataItemTableView = sorting("Journal Template Name", "Journal Batch Name", "Posting Date", "Document No.");
            RequestFilterFields = "Journal Template Name", "Journal Batch Name", "Posting Date";
            column(JournalTempName_GenJnlLine; "Journal Template Name")
            {
            }
            column(JournalBatchName_GenJnlLine; "Journal Batch Name")
            {
            }
            column(LineNo_GenJnlLine; "Line No.")
            {
            }
            column(Account_Type; "Account Type")
            { }
            column(Account_No_; "Account No.")
            { }
            column(RV_APV_No_; "RV_APV No.")
            { }
            column(GenJnlPostingDate; "Posting Date")
            { }
            column(GenPostDate_ddMMyy; GenPostDate)
            { }
            column(GenJnlAmount__LCY_; "Amount (LCY)")
            {
                AutoFormatExpression = GenJnlLine."Currency Code";
                AutoFormatType = 1;
            }
            column(AccountDescription; Description)
            { }

            column(GenAmtLCY; GenAmtLCY)
            { }

            column(GenJnlLine_Currency_Code; UpperCase("Currency Code"))
            { }
            column(PayToName; PayToName) { }
            column(VendorAddress; VendorAddress)
            {
            }
            column(VendorAddress2; VendorAddress2)
            {
            }
            column(VendorCountryRegionCode; VendorCountryRegionCode)
            {
            }
            column(VendorCity; VendorCity)
            {
            }
            column(VendorPostCode; VendorPostCode)
            {
            }
            column(DescriptionLine1; DescriptionLine[1])
            {
            }
            column(DescriptionLine2; DescriptionLine[2])
            {
            }
            column(Document_No_Comment; Comment)
            { }
            dataitem(VendorLedgerEntryApplyID; "Vendor Ledger Entry")
            {
                DataItemLink = "Vendor No." = field("Account No."), "Applies-to ID" = field("Applies-to ID");
                DataItemTableView = sorting("Posting Date") where("Applies-to ID" = filter('<>""'));

                column(Posting_Date_ByVID; "Posting Date")
                { }
                column(Document_No_ByVID; "Document No.")
                { }

                column(Amount_to_Apply_ByVID; Abs("Amount to Apply"))
                {
                    AutoFormatExpression = VendorLedgerEntryApplyID."Currency Code";
                    AutoFormatType = 1;
                }

                column(VendID; VendID)
                { }

                trigger OnAfterGetRecord()
                begin
                    VendID := true;
                end;
            }

            dataitem(VendorLedgerEntryApplyDoc; "Vendor Ledger Entry")
            {
                DataItemLink = "Vendor No." = field("Account No."), "Document Type" = field("Applies-to Doc. Type"), "Document No." = field("Applies-to Doc. No.");
                DataItemTableView = sorting("Posting Date") where("Applies-to Doc. No." = filter('<>""'));

                column(Posting_Date_ByVDoc; "Posting Date")
                { }
                column(Document_No_ByVDoc; "Document No.")
                { }
                column(Amount_to_Apply_ByVDoc; Abs("Amount to Apply"))
                {
                    AutoFormatExpression = VendorLedgerEntryApplyDoc."Currency Code";
                    AutoFormatType = 1;
                }
                column(VendDoc; VendDoc)
                { }

                trigger OnAfterGetRecord()
                begin
                    VendDoc := true;
                end;
            }

            dataitem(EmployeeLedgerEntryApplyID; "Employee Ledger Entry")
            {
                DataItemLink = "Employee No." = field("Account No."), "Applies-to ID" = field("Applies-to ID");
                DataItemTableView = sorting("Posting Date") where("Applies-to ID" = filter('<>""'));

                column(Posting_Date_ByEID; "Posting Date")
                { }
                column(Document_No_ByEID; "Document No.")
                { }
                column(Amount_to_Apply_ByEID; Abs("Amount to Apply"))
                {
                    AutoFormatExpression = EmployeeLedgerEntryApplyID."Currency Code";
                    AutoFormatType = 1;
                }
                column(EmplID; EmplID)
                { }

                trigger OnAfterGetRecord()
                begin
                    EmplID := true;
                end;
            }

            dataitem(EmployeeLedgerEntryApplyDoc; "Employee Ledger Entry")
            {
                DataItemLink = "Employee No." = field("Account No."), "Document Type" = field("Applies-to Doc. Type"), "Document No." = field("Applies-to Doc. No.");
                DataItemTableView = sorting("Posting Date") where("Applies-to Doc. No." = filter('<>""'));

                column(Posting_Date_ByEDoc; "Posting Date")
                { }
                column(Document_No_ByEDoc; "Document No.")
                { }
                column(Amount_to_Apply_ByEDoc; Abs("Amount to Apply"))
                {
                    AutoFormatExpression = EmployeeLedgerEntryApplyDoc."Currency Code";
                    AutoFormatType = 1;
                }
                column(EmplDoc; EmplDoc)
                { }

                trigger OnAfterGetRecord()
                begin
                    EmplDoc := true;
                end;
            }

            trigger OnAfterGetRecord()
            var
                Vend: Record Vendor;
                Empl: Record Employee;

                RptCheck: Report Check;
            begin
                GenPostDate := Format("Posting Date", 0, '<Closing><Day,2>/<Month,2>/<Year>');
                GenAmtLCY := Format(Abs("Amount"), 0, '<Precision,2><Sign><Integer Thousand><Decimals>');//"Amount (LCY)"


                case GenJnlLine."Account Type" of
                    "Gen. Journal Account Type"::Vendor:
                        begin
                            Vend.Get(GenJnlLine."Account No.");
                            PayToName := Vend.Name;
                            VendorAddress := Vend.Address;
                            VendorAddress2 := Vend."Address 2";
                            VendorCountryRegionCode := Vend."Country/Region Code";
                            VendorCity := Vend.City;
                            VendorPostCode := Vend."Post Code";
                        end;
                    "Gen. Journal Account Type"::Employee:
                        begin
                            Empl.Get(GenJnlLine."Account No.");
                            PayToName := Empl.FullName();
                            VendorAddress := Empl.Address;
                            VendorAddress2 := Empl."Address 2";
                            VendorCountryRegionCode := Empl."Country/Region Code";
                            VendorCity := Empl.City;
                            VendorPostCode := Empl."Post Code";
                        end;
                end;


                PayToName := GenJnlLine."RV_Account Name";//FDD017 2026/04/22: Client will change the Acct Name in case of temporary vendor/employee. 
                RptCheck.FormatNoText(DescriptionLine, Round(Abs("Amount"), 0.01), "Currency Code");//RptCheck.FormatNoText(DescriptionLine, Round("Amount (LCY)", 0.01), "Currency Code");
                Clear(VendID);
                Clear(VendDoc);
                Clear(EmplID);
                Clear(EmplDoc);
            end;
        }
    }

    rendering
    {
        layout("RV_PaymentVoucher.rdlc")
        {
            Type = RDLC;
            LayoutFile = '.\ReportLayout\RV_PaymentVoucher.rdlc';
            Caption = 'Payment Voucher';
            Summary = 'The Payment Voucher provides a basic layout.';
        }
        layout("RV_PaymentVoucherWithCheck.rdlc")
        {
            Type = RDLC;
            LayoutFile = '.\ReportLayout\RV_PaymentVoucherWithCheck.rdlc';
            Caption = 'Payment Voucher With Check';
            Summary = 'The Payment Voucher With Check provides a detailed layout.';
        }
    }


    var
        AmtToApply, TotalAmt : decimal;

        GenPostDate, GenAmtLCY : Text;

        VendID, VendDoc, EmplID, EmplDoc : Boolean;
        PayToName: Text;
        VendorAddress: Text[100];
        VendorAddress2: Text[50];
        VendorCountryRegionCode: Code[10];
        VendorCity: Text;
        VendorPostCode: Text;
        DescriptionLine: array[2] of Text[80];

}
