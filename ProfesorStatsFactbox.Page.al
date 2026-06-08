page 50125 "Profesor Stats Factbox"
{
    PageType = CardPart;
    SourceTable = Claustro;
    Caption = 'Estadísticas';

    layout
    {
        area(Content)
        {
            field("Num. ayud."; Rec."Num. ayud.")
            {
                ApplicationArea = All;
                Caption = 'Nº de ayudantes';
            }
            field("Número clases"; Rec."Número clases")
            {
                ApplicationArea = All;
                Caption = 'Nº de clases que imparte';
            }
        }
    }
}
