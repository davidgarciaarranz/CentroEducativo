page 50129 "Secretaria Cue"
{
    PageType = CardPart;
    SourceTable = "Secretaria Cue";
    Caption = 'Actividades';

    layout
    {
        area(Content)
        {
            cuegroup(Estadisticas)
            {
                Caption = 'Estadísticas del centro';

                field("Estudiantes Hombres"; Rec."Estudiantes Hombres")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Estudiantes List";
                }
                field("Estudiantes Mujeres"; Rec."Estudiantes Mujeres")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Estudiantes List";
                }
                field("Num Matriculas"; Rec."Num Matriculas")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Matriculas List";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
