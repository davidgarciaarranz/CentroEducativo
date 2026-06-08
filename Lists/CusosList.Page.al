page 50132 "Cursos List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Cursos;
    CardPageId = "Curso Card";
    Caption = 'Cursos';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo curso"; Rec."Codigo curso")
                {
                    ApplicationArea = All;
                }
                field("Nombre Curso"; Rec."Nombre Curso")
                {
                    ApplicationArea = All;
                }
                field("Desc. curso"; Rec."Desc. curso")
                {
                    ApplicationArea = All;
                }
                field("Créditos"; Rec."Créditos")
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
                }

            }
        }
    }
}