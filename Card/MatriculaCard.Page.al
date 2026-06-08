page 50133 "Matricula Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Matriculas;
    Caption = 'Matrícula Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Código curso"; Rec."Código curso")
                {
                    ApplicationArea = All;
                    ToolTip = 'Código del curso';
                    Importance = Promoted;
                }
                field(Sección; Rec.Sección)
                {
                    ApplicationArea = All;
                    ToolTip = 'Sección de la clase';
                    Importance = Promoted;
                }
                field("Código estudiante"; Rec."Código estudiante")
                {
                    ApplicationArea = All;
                    ToolTip = 'Código del estudiante';
                    Importance = Promoted;
                }
                field("Fecha matric."; Rec."Fecha matric.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Fecha de matriculación';
                    Importance = Promoted;
                }
                field("Hora matric."; Rec."Hora matric.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Hora de matriculación';
                    Importance = Promoted;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Informacion)
            {
                Caption = 'Información';
                action(Curso)
                {
                    ApplicationArea = All;
                    Caption = 'Curso';
                    RunObject = page "Curso Card";
                    RunPageLink = "Codigo curso" = field("Código curso");
                    Image = Certificate;
                }
                action(Clase)
                {
                    ApplicationArea = All;
                    Caption = 'Clase';
                    RunObject = page "Clases Card";
                    RunPageLink = "Codigo curso" = field("Código curso"), Sección = field(Sección);
                    Image = List;
                }
            }
            group(Estudiante)
            {
                Caption = 'Estudiante';
                action(Datos)
                {
                    ApplicationArea = All;
                    Caption = 'Datos';
                    RunObject = page "Estudiante Card";
                    RunPageLink = "Código estudiante" = field("Código estudiante");
                    Image = Customer;
                }
                action(Matriculas)
                {
                    ApplicationArea = All;
                    Caption = 'Matrículas';
                    RunObject = page "Matriculas List";
                    RunPageLink = "Código estudiante" = field("Código estudiante");
                    Image = List;
                }
                action(Tutor)
                {
                    ApplicationArea = All;
                    Caption = 'Tutor';
                    Image = User;

                    trigger OnAction()
                    var
                        Estudiante: Record Estudiantes;
                        TutorProf: Record Claustro;
                    begin
                        if not Estudiante.Get(Rec."Código estudiante") then
                            exit;

                        if Estudiante."Código tutor" = '' then
                            exit;

                        if TutorProf.Get(Estudiante."Código tutor") then
                            Page.Run(Page::"Claustro Card", TutorProf);
                    end;
                }
            }
        }
    }
}
