page 50138 "Clases Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Clases;
    Caption = 'Clase Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Codigo curso"; Rec."Codigo curso")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Sección; Rec.Sección)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Día; Rec.Día)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
            group(Localizacion)
            {
                Caption = 'Localización';
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Despacho; Rec.Despacho)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
            group(Profesores)
            {
                Caption = 'Profesores';
                field("Código profesor"; Rec."Código profesor")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
        {
            part(Estadisticas; "Clase Stats Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Codigo curso" = field("Codigo curso"), Sección = field(Sección);
            }
        }
    }
}
