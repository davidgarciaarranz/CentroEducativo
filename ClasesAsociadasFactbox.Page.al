page 50142 "Clases asociadas Factbox"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Clases;
    Caption = 'Clases asociadas';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Día; Rec.Día)
                {
                    ApplicationArea = All;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = All;
                }
                field("Código profesor"; Rec."Código profesor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
