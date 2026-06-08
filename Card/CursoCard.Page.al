page 50121 "Curso Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Cursos;
    Caption = 'Curso Card';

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
                }
                field("Nombre Curso"; Rec."Nombre Curso")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Desc. curso"; Rec."Desc. curso")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Créditos; Rec.Créditos)
                {
                    ApplicationArea = All;
                }
                field(Tarifa; Rec.Tarifa)
                {
                    ApplicationArea = All;
                }
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = All;
                    LookupPageId = "Departamentos List";
                    DrillDownPageId = "Departamentos List";
                }
            }
        }

        area(FactBoxes)
        {
            part(ClasesAsociadas; "Clases asociadas Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Codigo curso" = field("Codigo curso");
            }
        }
    }
}