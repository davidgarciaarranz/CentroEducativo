page 50123 "Estudiantes List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Estudiantes;
    CardPageId = "Estudiante Card";
    Caption = 'Estudiantes';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Código estudiante"; Rec."Código estudiante")
                {
                    ApplicationArea = All;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                }
                field(Sexo; Rec.Sexo)
                {
                    ApplicationArea = All;
                }
                field("Dirección"; Rec."Dirección")
                {
                    ApplicationArea = All;
                }
                field("Teléfono"; Rec."Teléfono")
                {
                    ApplicationArea = All;
                }
                field("Fecha nac."; Rec."Fecha nac.")
                {
                    ApplicationArea = All;
                }
                field("Código tutor"; Rec."Código tutor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}