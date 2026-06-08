page 50126 "Estudiantes Tutoria SubForm"
{
    PageType = ListPart;
    SourceTable = Estudiantes;
    Caption = 'Alumnos tutoría';
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Código estudiante"; Rec."Código estudiante")
                {
                    ApplicationArea = All;
                    Caption = 'Código estudiante';
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Estudiante)
            {
                Caption = 'Estudiante';

                action(Matriculas)
                {
                    ApplicationArea = All;
                    Caption = 'Matrículas';
                    Image = List;
                    RunObject = page "Matriculas List";
                    RunPageLink = "Código estudiante" = field("Código estudiante");
                }
                action(Datos)
                {
                    ApplicationArea = All;
                    Caption = 'Datos';
                    Image = Customer;
                    RunObject = page "Estudiante Card";
                    RunPageLink = "Código estudiante" = field("Código estudiante");
                }
            }
        }
    }
}
