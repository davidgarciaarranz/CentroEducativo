page 50141 "Clases List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Clases;
    CardPageId = "Clases Card";
    Caption = 'Clases';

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
                field("Sección"; Rec."Sección")
                {
                    ApplicationArea = All;
                }
                field("Día"; Rec."Día")
                {
                    ApplicationArea = All;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = All;
                }
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = All;
                }
                field(Despacho; Rec.Despacho)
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