page 50111 "RV Batch Templates"
{
    ApplicationArea = All;
    Caption = 'RV Batch Templates';
    PageType = List;
    SourceTable = "RV Batch Template";
    UsageCategory = Administration;
    DataCaptionFields = "Journal Type";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Journal Type"; Rec."Journal Type")
                {
                    ToolTip = 'Specifies the value of the Journal Type field.', Comment = '%';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the value of the No. Series field.', Comment = '%';
                }
                field("Posting No. Series"; Rec."Posting No. Series")
                {
                    ToolTip = 'Specifies the value of the Posting No. Series field.', Comment = '%';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the value of the Reason Code field.', Comment = '%';
                }
                field("Item Tracking on Lines"; Rec."Item Tracking on Lines")
                {
                    ToolTip = 'Specifies the value of the Item Tracking on Lines field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CreateJnls)
            {
                Caption = 'Create Journals';
                Image = Create;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                Visible = false;
                trigger OnAction()
                begin
                    if Rec.IsEmpty() then
                        Error('Please select a batch template to create journals.');

                    if RV_INV_SelectedLine.IsEmpty() then
                        Error('Please select at least one line to adjust.');

                    CreateJournals(RV_INV_SelectedLine, JnlType);
                end;
            }

            action(Batches)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Batches';
                Image = Description;
                RunObject = Page "Item Journal Batches";
                RunPageLink = "Created Automatically" = const(true), "Batch Template Name" = field(Name);
                ToolTip = 'View or edit multiple journals for a specific template. You can use batches when you need multiple journals of a certain type.';
                Scope = Repeater;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                Visible = BtnVisiable;
            }
        }
    }

    trigger OnOpenPage()
    begin
        //Rec.SetRange(SystemCreatedBy, UserSecurityId());

        if NeedFilter then begin
            Rec.SetRange("Journal Type", JnlType);
            BtnVisiable := false;
        end else
            BtnVisiable := true;

        CurrPage.SetTableView(Rec);
    end;

    Procedure SetFilter(var SelectedLine: Record "RV.Available Invy. Line" Temporary; JnlTypeFilter: Enum "RV Batch Template Type")
    begin
        NeedFilter := True;
        JnlType := JnlTypeFilter;
        RV_INV_SelectedLine.Copy(SelectedLine, true);
    end;



    var
        UserName: Text[50];
        JnlType: enum "RV Batch Template Type";
        NeedFilter: Boolean;
        RV_INV_SelectedLine: Record "RV.Available Invy. Line" Temporary;
        BtnVisiable: Boolean;


    procedure CreateJournals(var SelectedLine: Record "RV.Available Invy. Line" Temporary; JnlType: Enum "RV Batch Template Type")
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ItemJnlLineReserve: Codeunit "Item Jnl. Line-Reserve";
        DimensionManagement: Codeunit DimensionManagement;
        NoSeriesLine: Record "No. Series Line";
        NoSeries: Codeunit "No. Series";
        SourceCodeSetup: Record "Source Code Setup";
        ReservationManagement: Codeunit "Reservation Management";
        ReservationEntry: Record "Reservation Entry";
        RVSetup: Record "RV RIKEVITA Setup";
        BatchName, DocNo : Code[10];
        LineNo: Integer;
        DimensionSetID: Integer;
        GlobalDim1Code: Code[20];
        GlobalDim2Code: Code[20];
    begin
        RVSetup.Get();
        if RVSetup."Auto Batch Nos." = '' then
            Error('Please setup Auto Batch Nos. in the RIKEVITA Setup page to use this function.');

        //if SelectedLine.FindSet() then begin
        SourceCodeSetup.Get();

        // Get Journal Batch Template
        ItemJournalTemplate.Reset();
        ItemJournalTemplate.SetRange(Type, JnlType);

        if not ItemJournalTemplate.FindFirst() then
            Error('Item Journal Template for Type [%1] was not found.', Format(JnlType));

        EnsureMonthlyLine(RVSetup."Auto Batch Nos.");
        BatchName := NoSeries.GetNextNo(RVSetup."Auto Batch Nos.", WorkDate());//GetNextNo will update Last Used No. in No. Series Line table, PeekNextNo will keep it.
        if BatchName = '' then
            Error('No. Series [%1] has no available numbers for the current month.', RVSetup."Auto Batch Nos.");

        ItemJournalBatch.Reset();
        ItemJournalBatch.SetRange("Journal Template Name", ItemJournalTemplate.Name);
        ItemJournalBatch.SetRange(Name, BatchName);
        if not ItemJournalBatch.FindFirst() then begin
            ItemJournalBatch.Init();
            ItemJournalBatch."Journal Template Name" := ItemJournalTemplate.Name;
            ItemJournalBatch."No. Series" := Rec."No. Series";
            ItemJournalBatch."Posting No. Series" := Rec."Posting No. Series";
            ItemJournalBatch."Reason Code" := Rec."Reason Code";
            ItemJournalBatch.Name := BatchName;
            ItemJournalBatch."Batch Template Name" := Rec.Name;
            ItemJournalBatch."Created Automatically" := true;
            ItemJournalBatch.Insert(true);
        end;

        /* ItemJournalLine.Reset();
        ItemJournalLine.SetRange("Journal Template Name", ItemJournalTemplate.Name);
        ItemJournalLine.SetRange("Journal Batch Name", BatchName);
        ItemJournalLine.SetRange(SystemCreatedBy, UserSecurityId());
        if ItemJournalLine.FindSet() then
            repeat
                if ItemJournalLine.ReservEntryExist() then begin
                    //ItemJnlLineReserve.DeleteLine(ItemJournalLine);
                    ReservationManagement.SetReservSource(ItemJournalLine);
                    ReservationManagement.SetItemTrackingHandling(1);
                    // Allow Deletion
                    ReservationManagement.DeleteReservEntries(true, 0);
                    ItemJournalLine.CalcFields("Reserved Qty. (Base)");

                end;

                ItemJournalLine.Delete(true);
            until ItemJournalLine.Next() = 0; */

        DocNo := NoSeries.GetNextNo(Rec."No. Series", WorkDate());//GetNextNo will update Last Used No. in No. Series Line table, PeekNextNo will keep it.
        if DocNo = '' then
            Error('No. Series [%1] has no available numbers for the current template.', Rec."No. Series");

        Repeat
            LineNo += 10000;

            // Get Dimension Set ID from latest Item Ledger Entry.
            DimensionSetID :=
                GetDimensionSetID(
                    SelectedLine."Item No.",
                    SelectedLine."Lot No.",
                    SelectedLine.Location);

            DimensionManagement.UpdateGlobalDimFromDimSetID(
                DimensionSetID,
                GlobalDim1Code,
                GlobalDim2Code);

            ItemJournalLine.Init();

            ItemJournalLine."Journal Template Name" := ItemJournalTemplate.Name;
            ItemJournalLine."Journal Batch Name" := BatchName;
            ItemJournalLine."Line No." := LineNo;

            ItemJournalLine.Validate("Source Code", ItemJournalTemplate."Source Code");//SourceCodeSetup."Item Reclass. Journal");
            ItemJournalLine.Validate("Posting Date", WorkDate());
            ItemJournalLine.Validate("Document No.", DocNo);

            if JnlType = JnlType::Transfer then
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer)
            else if JnlType = JnlType::Item then
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");

            //ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);
            ItemJournalLine.Validate("Item No.", SelectedLine."Item No.");
            ItemJournalLine.Validate("Location Code", SelectedLine.Location);
            ItemJournalLine.Validate("Bin Code", SelectedLine."Bin Code");
            ItemJournalLine.Validate("Unit of Measure Code", SelectedLine."Base Unit of Measure");
            ItemJournalLine.Validate(Quantity, SelectedLine."Base Unit Invy. Qty.");//SelectedLine."Supp. Unit Qty.");
            ItemJournalLine.Validate("Reason Code", Rec."Reason Code");
            ItemJournalLine."Expiration Date" := SelectedLine."Expiration Date";
            // Original Lot No.
            ItemJournalLine."Lot No." := SelectedLine."Lot No.";

            if JnlType = JnlType::Transfer then begin
                ItemJournalLine.Validate("New Location Code", SelectedLine.Location);
                ItemJournalLine.Validate("New Bin Code", SelectedLine."Bin Code");
                //ItemJournalLine."New Lot No." := SelectedLine."Lot No.";
                ItemJournalLine."New Item Expiration Date" := SelectedLine."Expiration Date";
            end;

            ItemJournalLine."Dimension Set ID" := DimensionSetID;
            ItemJournalLine."Shortcut Dimension 1 Code" := GlobalDim1Code;
            ItemJournalLine."Shortcut Dimension 2 Code" := GlobalDim2Code;

            ItemJournalLine.Insert(true);

            // Create standard Item Tracking entries.
            ItemJnlLineReserve.CreateItemTracking(ItemJournalLine);

            ReservationEntry.Reset();
            ReservationEntry.SetRange("Source Type", Database::"Item Journal Line");
            ReservationEntry.SetRange("Source Subtype", ItemJournalLine."Entry Type".AsInteger());
            ReservationEntry.SetRange("Source ID", ItemJournalLine."Journal Template Name");
            ReservationEntry.SetRange("Source Batch Name", ItemJournalLine."Journal Batch Name");
            ReservationEntry.SetRange("Source Ref. No.", ItemJournalLine."Line No.");
            ReservationEntry.SetRange("Lot No.", ItemJournalLine."Lot No.");
            if ReservationEntry.FindSet() then
                repeat
                    ReservationEntry.Validate("New Lot No.", ItemJournalLine."Lot No.");
                    ReservationEntry.Validate("New Expiration Date", ItemJournalLine."Expiration Date");
                    ReservationEntry.Modify(true);
                until ReservationEntry.Next() = 0;
        until SelectedLine.Next() = 0;

        SelectedLine.DeleteAll();

        ItemJournalLine.FilterGroup(2);
        ItemJournalLine.SetRange("Journal Template Name", ItemJournalTemplate.Name);
        ItemJournalLine.FilterGroup(0);
        ItemJournalLine.SetRange("Journal Batch Name", BatchName);
        //ItemJournalLine.SetRange(SystemCreatedBy, UserSecurityId());

        ItemJournalLine."Journal Template Name" := ItemJournalTemplate.Name;
        ItemJournalLine."Journal Batch Name" := BatchName;

        if JnlType = JnlType::Transfer then
            Page.Run(Page::"Item Reclass. Journal", ItemJournalLine)
        else if JnlType = JnlType::Item then
            Page.Run(Page::"Item Journal", ItemJournalLine)
        //end else
        //    Error('Please select at least one line to adjust.');
    end;

    procedure EnsureMonthlyLine(SeriesCode: Code[20])
    var
        NoSeriesMgt: Codeunit "No. Series";
        NoSeriesSetup: Codeunit "No. Series - Setup";
        CurrentLine: Record "No. Series Line";
        ExistingLine: Record "No. Series Line";
        LastLine: Record "No. Series Line";
        NewLine: Record "No. Series Line";
        FirstOfMonth: Date;
        Prefix: Text;
        NextLineNo: Integer;
    begin
        FirstOfMonth := CalcDate('<-CM>', WorkDate());   // 1st day of current month

        if NoSeriesMgt.GetNoSeriesLine(CurrentLine, SeriesCode, WorkDate(), true) then
            if (CurrentLine."Starting Date" = 0D) then
                exit;

        ExistingLine.SetRange("Series Code", SeriesCode);
        ExistingLine.SetRange("Starting Date", FirstOfMonth);
        ExistingLine.SetRange(Open, true);
        if not ExistingLine.IsEmpty() then
            exit;

        //YYMM
        Prefix := Format(WorkDate(), 0, '<Year,2><Month,2>');   // 如 2612

        LastLine.SetRange("Series Code", SeriesCode);
        if LastLine.FindLast() then
            NextLineNo := LastLine."Line No." + 10000
        else
            NextLineNo := 10000;

        NewLine.Init();
        NewLine."Series Code" := SeriesCode;
        NewLine."Line No." := NextLineNo;
        NewLine."Starting Date" := FirstOfMonth;
        NewLine."Starting No." := CopyStr(Prefix + '000001', 1, 20);   // YYMM000001
        NewLine."Ending No." := CopyStr(Prefix + '999999', 1, 20);     // YYMM999999
        NewLine."Increment-by No." := 1;
        NewLine.Open := NoSeriesSetup.CalculateOpen(NewLine);           // new line must be true
        NewLine.Insert(true);

        // NoSeriesSetup.UpdateNoSeriesLine(NewLine, NewLine."Starting No.", '');
    end;


    procedure GetDimensionSetID(ItemNo: Code[20]; LotNo: Code[50]; Cons_Location: Code[10]): Integer
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Entry No.");
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Location Code", Cons_Location);
        ItemLedgerEntry.SetRange("Lot No.", LotNo);

        // Use the Item Ledger Entry with the largest Entry No.
        if ItemLedgerEntry.FindLast() then
            exit(ItemLedgerEntry."Dimension Set ID");

        Error(
            'Item Ledger Entry not found. Item No.: %1, Lot No.: %2',
            ItemNo, LotNo);
    end;
}
