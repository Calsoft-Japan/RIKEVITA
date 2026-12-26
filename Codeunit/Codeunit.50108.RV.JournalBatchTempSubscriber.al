codeunit 50108 "RV JournalBatchTemp Subscriber"
{
    /* [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", OnAfterCode, '', false, false)]
    local procedure "Item Jnl.-Post Batch_OnAfterCode"(var ItemJournalLine: Record "Item Journal Line"; ItemJournalBatch: Record "Item Journal Batch"; ItemRegNo: Integer; WhseRegNo: Integer)
    var
        ItemJnl: Record "Item Journal Line";
    begin
        if not ItemJournalBatch."Created Automatically" then
            exit;

        ItemJnl.Reset();
        ItemJnl.SetRange("Journal Template Name", ItemJournalLine."Journal Template Name");
        ItemJnl.SetRange("Journal Batch Name", ItemJournalLine."Journal Batch Name");
        if not ItemJnl.FindSet() then
            ItemJournalBatch.Delete(True);
    end; */

    /* [EventSubscriber(ObjectType::Page, Page::"Item Journal Batches", OnBeforeOnOpenPage, '', false, false)]
    local procedure "Item Journal Batches_OnBeforeOnOpenPage"(var ItemJournalBatch: Record "Item Journal Batch"; var IsHandled: Boolean)
    begin
        //ItemJournalBatch.SetRange("Created Automatically", true);
    end; */

}
