page 50139 "Matriculas List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Matriculas;
    Caption = 'Matrículas';
    CardPageId = "Matricula Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Código curso"; Rec."Código curso")
                {
                    ApplicationArea = All;
                    ToolTip = 'Especifica el código del curso.';
                }
                field("Sección"; Rec."Sección")
                {
                    ApplicationArea = All;
                    ToolTip = 'Especifica la sección de la clase.';
                }
                field("Código estudiante"; Rec."Código estudiante")
                {
                    ApplicationArea = All;
                    ToolTip = 'Especifica el código del estudiante.';
                }
                field("Fecha matric."; Rec."Fecha matric.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Especifica la fecha de matriculación.';
                }
                field("Hora matric."; Rec."Hora matric.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Especifica la hora de matriculación.';
                }
            }
        }
    }
}