/// <summary>
/// Codeunit RV HS Code Notification Job (ID 50205)
/// FDD013 2026/12/02: New. (Bobby.ji)
/// </summary>
codeunit 50205 "RV HS Code Notification Job"
{
    trigger OnRun()
    begin
        if not RIKEVITASetup.Get() then
            exit;

        Recipient := RIKEVITASetup."Notify-to Email Address";
        if Recipient = '' then
            exit;

        CertificateList.Reset();
        CertificateList.SetRange("Notification Required", true);
        if CertificateList.FindSet() then begin
            repeat
                if Format(CertificateList."Notification Calculation") <> '' then begin
                    ExpiredDate := CalcDate(CertificateList."Notification Calculation", Today);
                    CertificateManagementList.Reset();
                    CertificateManagementList.SetRange("ISO Certificate", CertificateList.Code);
                    CertificateManagementList.SetFilter(CertificateManagementList."End Date", '<=%1', ExpiredDate);
                    if CertificateManagementList.FindSet() then begin
                        repeat
                            SentMails(CertificateList.Code, Recipient);
                        until CertificateManagementList.Next() = 0;
                    end;
                end;
            until CertificateList.Next() = 0;
        end;



    end;

    var
        RIKEVITASetup: Record "RV RIKEVITA Setup";
        CertificateList: Record "RV ISO Certificate Code";
        CertificateManagementList: Record "RV Vendor ISO Certificate Line";
        Recipient: Text[250];
        ExpiredDate: Date;

    local procedure SentMails(CertificateCode: Code[20]; Recipient: Text[250])
    var
        CU_Email: Codeunit Email;
        CU_EmailMessage: Codeunit "Email Message";
        CuEmailAccount: Codeunit "Email Account";
        TempCuEmailAccount: Record "Email Account" temporary;
        PRDLink, AppLink : Text;
        SubjectLbl: Label 'RV_Certificate <%1> Expiry Notification';
        BodyLbl: Label 'Some <%1> are nearing expiration. Please check them on the Certificate Management list page.<br> <br> <br><a href="%2">HS Code Management</a>';
    begin
        Clear(CU_EmailMessage);
        PRDLink := GetUrl(ClientType::Web, CompanyName, ObjectType::Page, Page::"RV HS Code Management");
        CU_EmailMessage.Create(Recipient, StrSubstNo(SubjectLbl, CertificateCode), StrSubstNo(BodyLbl, CertificateCode, PRDLink));

        CuEmailAccount.GetAllAccounts(TempCuEmailAccount);
        TempCuEmailAccount.Reset;
        TempCuEmailAccount.SetRange(Name, 'Current User');
        if TempCuEmailAccount.FindFirst() then
            CU_Email.Send(CU_EmailMessage, TempCuEmailAccount)
        else
            CU_Email.Send(CU_EmailMessage);
    end;
}
