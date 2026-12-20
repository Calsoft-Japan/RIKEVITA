namespace RIKEVITA.RIKEVITA;

using Microsoft.Inventory.Journal;

tableextension 50113 "RV Item Journal Batch Ext" extends "Item Journal Batch"
{
    fields
    {
        field(50100; "Batch Template Name"; Code[20])
        {
            Caption = 'Batch Template Name';
            DataClassification = ToBeClassified;
        }
        field(50101; "Created Automatically"; Boolean)
        {
            Caption = 'Created Automatically';
            DataClassification = ToBeClassified;
            InitValue = false;
        }
    }
}
