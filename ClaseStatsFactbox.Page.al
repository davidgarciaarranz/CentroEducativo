page 50122 "Clase Stats Factbox"
{
    PageType = CardPart;
    SourceTable = Clases;
    Caption = 'Estadísticas';

    layout
    {
        area(Content)
        {
            field(NumMatriculas; GetNumMatriculas())
            {
                ApplicationArea = All;
                Caption = 'Nº matrículas';
                Editable = false;
            }
        }
    }

    local procedure GetNumMatriculas(): Integer
    var
        MatriculaRec: Record Matriculas;
    begin
        MatriculaRec.SetRange("Código curso", Rec."Codigo curso");
        MatriculaRec.SetRange(Sección, Rec.Sección);
        exit(MatriculaRec.Count);
    end;
}
