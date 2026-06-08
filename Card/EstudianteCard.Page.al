page 50124 "Estudiante Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Estudiantes;
    Caption = 'Estudiante Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Código estudiante"; Rec."Código estudiante")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(Sexo; Rec.Sexo)
                {
                    ApplicationArea = All;
                }
                field("Fecha nac."; Rec."Fecha nac.")
                {
                    ApplicationArea = All;
                }
            }
            group(Comunicacion)
            {
                Caption = 'Comunicación';

                field(Dirección; Rec.Dirección)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Especifica la dirección de residencia.';
                }
                field(Teléfono; Rec.Teléfono)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Especifica el número telefónico de contacto.';
                }
            }
            group(Tutoria)
            {
                Caption = 'Tutoría';

                field("Código tutor"; Rec."Código tutor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(NuevaMatricula)
            {
                ApplicationArea = All;
                Caption = 'Nueva matrícula';
                Image = NewDocument;
                RunObject = page "Matricula Card";
                RunPageLink = "Código estudiante" = field("Código estudiante");
                RunPageMode = Create;
            }
        }
        area(Navigation)
        {
            action(Matriculas)
            {
                ApplicationArea = All;
                Caption = 'Matrículas';
                Image = List;
                RunObject = page "Matriculas List";
                RunPageLink = "Código estudiante" = field("Código estudiante");
            }
        }
    }
}
