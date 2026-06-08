page 50127 "Claustro Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Claustro;
    Caption = 'Profesor Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Código profesor"; Rec."Código profesor")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Dirección"; Rec."Dirección")
                {
                    ApplicationArea = All;
                }
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = All;
                }
            }
            group(Laboral)
            {
                Caption = 'Laboral';

                field("Fecha contr."; Rec."Fecha contr.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
            part(AlumnosTutoria; "Estudiantes Tutoria SubForm")
            {
                ApplicationArea = All;
                SubPageLink = "Código tutor" = field("Código profesor");
            }
        }
        area(FactBoxes)
        {
            part(Estadisticas; "Profesor Stats Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Código profesor" = field("Código profesor");
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(NuevoAlumno)
            {
                ApplicationArea = All;
                Caption = 'Nuevo alumno';
                Image = NewCustomer;
                RunObject = page "Estudiante Card";
                RunPageLink = "Código tutor" = field("Código profesor");
                RunPageMode = Create;
            }
        }
    }
}
