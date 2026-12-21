/// <summary>
/// PageExtension RV_ItemJnl (ID 50908) extends "Item Journal"
/// FDD028 2026/05/22: New. (Shawn) 
/// On-demand request: add RV_Item Journal Comment by Bobby 09/11/2026
/// </summary>
pageextension 50908 "RV_ItemJnl Ext" extends "Item Journal"
{
    layout
    {
        addafter("Bin Code")
        {
            field("Item Journal Comment"; Rec."RV_Item Journal Comment")//On-demand request
            {
                Editable = true;
                ApplicationArea = All;
            }
            field("Source Type"; Rec."Source Type")
            {
                Editable = true;
                Visible = false;
                ApplicationArea = All;
            }
            field("Source No."; Rec."Source No.")
            {
                Editable = true;
                Visible = false;
                ApplicationArea = All;
            }
        }
    }

    actions
    {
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
