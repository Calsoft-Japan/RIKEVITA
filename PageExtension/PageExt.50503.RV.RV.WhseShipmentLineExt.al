namespace RIKEVITA.RIKEVITA;

using Microsoft.Warehouse.Document;

pageextension 50503 xx extends "Whse. Shipment Lines"
{
    layout
    {
        movebefore("Variant Code"; "No.")
        movebefore("Variant Code"; "Source No.")
        movebefore("Variant Code"; "Item No.")


    }
}