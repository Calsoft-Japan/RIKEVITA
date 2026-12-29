/// <summary>
/// Table RIKEVITA Setup (ID 50100).
/// FDD030 2026/02/23: New. (Stephen)
/// FDD008 2026/03/15: New field "Stuffing Date Calculation". (Liuyang)/// 
/// FDD009 2026/04/29: Charge Allocation fields Added. (Shawn)
/// FDD021 2026/05/11: Bank Information fields Added. (Bobby)
/// FDD028 2026/05/17: Item Trace fields Added. (Shawn)
/// FDD006 2026/07/17: Add fields (Stephen)
/// Additional requirement 2026/11/12: Add Department Dimension Code. (Bobby)
/// </summary>
table 50100 "RV RIKEVITA Setup"
{
    Caption = 'RIKEVITA Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            Description = 'FDD030';
        }
        field(2; "Notification Calculation"; Code[10])
        {
            Caption = 'Notification Calculation';
            Description = 'FDD030';
        }
        field(3; "Notify-to Email Address"; Text[50])
        {
            Caption = 'Notify-to Email Address';
            Description = 'FDD030';
        }
        field(4; "Stuffing Date Calculation"; DateFormula)
        {
            Caption = 'Stuffing Date Calculation';
            Description = 'FDD008';
        }
        field(5; "ACC Site Analysis Code"; Code[20])
        {
            Caption = 'ACC Site Analysis Code';
            Description = 'FDD034';
        }
        field(6; "Updated Warehouse Entry No."; Integer)
        {
            Caption = 'Updated Warehouse Entry No.';
            Description = 'CR002';
        }
        field(112; "IQC No. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IQC No. Nos.';
            TableRelation = "No. Series";
        }
        field(113; "COA No. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'COA No. Nos.';
            TableRelation = "No. Series";
        }

        field(114; "FP Inventory Posting Group"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'FP Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
            ValidateTableRelation = false;
        }
        field(115; "WIP Inventory Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'WIP Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
        }
        field(116; "PQC No. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'PQC No. Nos.';
            TableRelation = "No. Series";
        }
        field(117; "FQC No. Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'FQC No. Nos.';
            TableRelation = "No. Series";
        }
        // field(118; "QC Reclass Jnl Template Name"; Code[10])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'QC Reclass Jnl Template Name';
        //     TableRelation = "Item Journal Template";
        //     Description = 'FG-039';
        // }

        // field(119; "QC Reclass Jnl Batch Name"; Code[10])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'QC Reclass Jnl Batch Name';
        //     TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("QC Reclass Jnl Template Name"));
        //     Description = 'FG-039';
        // }
        field(122; "NC Location Code"; Code[10])
        {
            Caption = 'NC Location Code';
            TableRelation = Location;
        }
        field(123; "NC Bin Code"; Code[20])
        {
            Caption = 'NC Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("NC Location Code"));
        }

        field(10; "Recipient Ref. Code"; Code[10])
        {
            Description = 'FDD017';
        }
        field(11; "MUFG PIC 1"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MUFG PIC 1 Email';
        }
        field(12; "MUFG PIC 2"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MUFG PIC 2 Email';
        }
        field(13; "MUFG PIC 3"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MUFG PIC 3 Email';
        }
        field(14; "MayBank PIC 1"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MayBank PIC 1 Email';
        }
        field(15; "MayBank PIC 2"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MayBank PIC 2 Email';
        }
        field(16; "MayBank PIC 3"; Text[80])
        {
            Description = 'FDD017';
            Caption = 'MayBank PIC 3 Email';
        }
        field(17; "Demostic Excel Template"; Blob)
        {
            Description = 'FDD017';
        }
        field(18; "Jompay Excel Template"; Blob)
        {
            Description = 'FDD017';
        }
        field(19; "GIRO Excel Template"; Blob)
        {
            Description = 'FDD017';
        }
        field(22; "No. Series for Chg. Calc."; Code[20])
        {
            Description = 'FDD009';
            Caption = 'No. Series for Chg. Calc.';
            TableRelation = "No. Series".Code;
        }
        field(23; "01-COO"; Code[20])
        {
            Description = 'FDD009';
            Caption = '01-COO';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(24; "02-FORWARDING"; Code[20])
        {
            Description = 'FDD009';
            Caption = '02-FORWARDING';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(25; "03-FUMIGATION"; Code[20])
        {
            Description = 'FDD009';
            Caption = '03-FUMIGATION';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(26; "04-HEALTH"; Code[20])
        {
            Description = 'FDD009';
            Caption = '04-HEALTH';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(27; "05-PALLETIZING"; Code[20])
        {
            Description = 'FDD009';
            Caption = '05-PALLETIZING';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(28; "06-PHYTO"; Code[20])
        {
            Description = 'FDD009';
            Caption = '06-PHYTO';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(29; "07-STUFFING"; Code[20])
        {
            Description = 'FDD009';
            Caption = '07-STUFFING';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(30; "08-TRANSPORT"; Code[20])
        {
            Description = 'FDD009';
            Caption = '08-TRANSPORT';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(31; "09-REACH"; Code[20])
        {
            Description = 'FDD009';
            Caption = '09-REACH';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(32; "10-Label"; Code[20])
        {
            Description = 'FDD009';
            Caption = '10-Label';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(33; "11-OF"; Code[20])
        {
            Description = 'FDD009';
            Caption = '11-OF';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(34; "99-OTHERS"; Code[20])
        {
            Description = 'FDD009';
            Caption = '99-OTHERS';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(35; "Freight Charge Item No"; Code[20])
        {
            Description = 'FDD009';
            Caption = 'Freight Charge Item No';
            TableRelation = "Item"."No." where(Type = const("Non-Inventory"));
        }
        field(36; "HTP Adjustment"; Code[20])
        {
            Description = 'FDD009';
            Caption = 'HTP Adjustment';
            TableRelation = Item."No." where(Type = const("Non-Inventory"));
        }
        field(37; "Chg. Calc. UOM (KG)"; Code[10])
        {
            Description = 'FDD009';
            Caption = 'Chg. Calc. UOM (KG)';
            TableRelation = "Unit of Measure".Code;
        }
        field(38; "ILE Last Entry No."; Integer)
        {
            Description = 'FDD100';
            Caption = 'Last Item Ledger Entry#';
        }
        field(39; "VE Last Entry No."; Integer)
        {
            Description = 'FDD100';
            Caption = 'Last Value Entry#';
        }
        field(40; "Calc. Item No."; Text[100])
        {
            Description = 'FDD100';
            Caption = 'Calc. Item Filter';
        }
        field(41; "USD Bank Name"; Text[100])
        {
            Description = 'FDD021';
            Caption = 'USD Bank Name';
        }
        field(42; "USD Bank Branch No."; Text[20])
        {
            Description = 'FDD021';
            Caption = 'USD Bank Branch No.';
        }
        field(43; "USD Bank Account No."; Text[20])
        {
            Description = 'FDD021';
            Caption = 'USD Bank Account No.';
        }
        field(44; "MYR Bank Name"; Text[100])
        {
            Description = 'FDD021';
            Caption = 'MYR Bank Name';
        }
        field(45; "MYR Bank Branch No."; Text[20])
        {
            Description = 'FDD021';
            Caption = 'MYR Bank Branch No.';
        }
        field(46; "MYR Bank Account No."; Text[30])
        {
            Description = 'FDD021';
            Caption = 'MYR Bank Account No.';
        }
        field(47; "ID No."; Code[30])
        {
            Description = 'FDD021';
            Caption = 'ID No.';
        }
        field(48; "Start Date (Item Trace)"; Date)
        {
            Description = 'FDD028';
            Caption = 'Start Date (Item Trace)';
        }
        field(49; "End Date (Item Trace)"; Date)
        {
            Description = 'FDD028';
            Caption = 'End Date (Item Trace)';
        }
        field(50; "Item No. (Item Trace)"; Text[250])
        {
            Description = 'FDD028';
            Caption = 'Item No. (Item Trace)';
        }
        field(51; "ILE Last Entry No (Item Trace)"; Integer)
        {
            Description = 'FDD028';
            Caption = 'ILE Last Entry No. (Item Trace)';
        }
        field(52; "Segment Dim. Code"; Code[20])
        {
            Description = 'Common Function';
            Caption = 'Segment Dimension Code';
            TableRelation = Dimension;
        }
        field(53; "Item Type Dim. Code"; Code[20])
        {
            Description = 'Common Function';
            Caption = 'Item Type Dimension Code';
            TableRelation = Dimension;
        }
        field(54; "SITE Dim. Code"; Code[20])
        {
            Description = 'Common Function';
            Caption = 'SITE Dimension Code';
            TableRelation = Dimension;
            trigger OnValidate()
            begin
                "Updated Warehouse Entry No." := 0;
            end;
        }
        field(55; "Internal Use Dim. Code"; Code[20])
        {
            Caption = 'Internal Use Dimension Code';
            TableRelation = Dimension;
            trigger OnValidate()
            begin
                "Updated Warehouse Entry No." := 0;
            end;

        }
        field(56; "Reason Code for Shipping"; Code[10])
        {
            Caption = 'Reason Code for Shipping Activity';
            ToolTip = 'Specifies the reason code during Item journal creation for Warehouse Shipment.';
            TableRelation = "Reason Code";
        }
        field(57; "Bin Code Filter for Shipping"; Code[250])
        {
            Caption = 'Bin Code Filter for Shipping Activity';
            ToolTip = 'Specifies the bin code filter during Item journal creation for Warehouse Shipment.';
        }
        field(50600; "Holding Period for Air"; DateFormula)
        {
            Description = 'FDD006';
            Caption = 'Holding Period for Air';
        }
        field(50601; "FP Inter-Use Location"; Code[20])
        {
            Description = 'FDD006';
            Caption = 'FP Inter-Use Location';
            TableRelation = Location;
        }
        field(50200; "KG Unit Code"; Code[10])
        {
            Description = 'FDD019';
            Caption = 'KG Unit Code';
            TableRelation = "Unit of Measure";
        }
        field(50201; "Department Dimension Code"; Code[10])
        {
            Description = 'Department Code';
            Caption = 'Department Dimension Code';
            TableRelation = Dimension;
        }

        field(7; "Auto Batch Nos."; Code[20])
        {
            Description = 'CR005-163';
            Caption = 'Auto Batch Nos.';
            TableRelation = "No. Series";
        }

    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
