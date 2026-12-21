/// <summary>
/// PageExtension RV_ItemReclassJnl (ID 50910) extends "Item Reclass. Journal"
/// FDD102 2026/11/19: New. (Shawn) 
/// </summary>
pageextension 50910 "RV_ItemReclassJnl Ext" extends "Item Reclass. Journal"
{
    actions
    {
        addafter("&Print")
        {
            action("PrintBinMovement")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Print Bin Movement';
                Ellipsis = true;
                Image = PrintExcise;

                trigger OnAction()
                begin
                    Rec.SetRange("Journal Template Name", Rec."Journal Template Name");
                    Rec.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    Report.RunModal(Report::"RV Item Reclass. for Whse", true, true, Rec);
                end;

            }
        }

        addafter("&Print_Promoted")
        {

            actionref("PrintBinMovement_Promoted"; "PrintBinMovement")
            {
            }
        }


        modify("Post")
        {
            trigger OnAfterAction()
            begin
                DelAutoBatch();
            end;
        }

        modify("Post and &Print")
        {
            trigger OnAfterAction()
            begin
                DelAutoBatch();
            end;
        }
    }

    local procedure DelAutoBatch()
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJnl: Record "Item Journal Line";
    begin
        ItemJournalBatch.Reset();
        ItemJournalBatch.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJournalBatch.SetRange(Name, Rec."Journal Batch Name");
        if ItemJournalBatch.FindSet() then begin
            if not ItemJournalBatch."Created Automatically" then
                exit;

            ItemJnl.Reset();
            ItemJnl.SetRange("Journal Template Name", Rec."Journal Template Name");
            ItemJnl.SetRange("Journal Batch Name", Rec."Journal Batch Name");
            if not ItemJnl.FindSet() then
                ItemJournalBatch.Delete(True);

            CurrPage.Close();
        end;
    end;
}
