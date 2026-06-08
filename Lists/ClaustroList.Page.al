page 50135 "Claustro List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Claustro;
    CardPageId = "Claustro Card";
    Caption = 'Claustro';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Código profesor"; Rec."Código profesor")
                {
                    ApplicationArea = All;
                }

                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                }

                field("Dirección"; Rec."Dirección")
                {
                    ApplicationArea = All;
                }

                field("Fecha contr."; Rec."Fecha contr.")
                {
                    ApplicationArea = All;
                }

                field("Num. ayud."; Rec."Num. ayud.")
                {
                    ApplicationArea = All;
                }

                field(Sueldo; Rec.Sueldo)
                {
                    ApplicationArea = All;
                }

                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = All;
                }
                field("Número clases"; Rec."Número clases")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}