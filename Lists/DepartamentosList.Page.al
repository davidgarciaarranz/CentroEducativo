page 50136 "Departamentos List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Departamentos;
    CardPageId = "Departamento Card";
    Caption = 'Departamentos';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo dept."; Rec."Codigo dept.")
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
                field("Código director"; Rec."Código director")
                {
                    ApplicationArea = All;
                }
                field("Promedio Tarifas"; Rec."Promedio Tarifas")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}