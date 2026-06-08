page 50128 "Departamento Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Departamentos;
    Caption = 'Departamento Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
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
                field("Código director"; Rec."Código director")
                {
                    ApplicationArea = All;
                }
                field("Promedio Tarifas"; Rec."Promedio Tarifas")
                {
                    ApplicationArea = All;
                    Caption = 'Promedio tarifa lab.';
                    // Para que navegue a la lista de cursos subyacente
                    DrillDownPageId = "Cursos List";
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Departamento)
            {
                Caption = 'Departamento';

                action(Profesores)
                {
                    ApplicationArea = All;
                    Caption = 'Profesores';
                    Image = Employee;
                    RunObject = page "Claustro List";
                    RunPageLink = "Codigo dept." = field("Codigo dept.");
                }
                action(Director)
                {
                    ApplicationArea = All;
                    Caption = 'Director';
                    Image = PersonInCharge;
                    RunObject = page "Claustro Card";
                    RunPageLink = "Código profesor" = field("Código director");
                }
            }
        }
    }
}
