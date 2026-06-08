page 50140 "Personal List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Personal;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Código personal"; Rec."Código personal")
                {
                    ApplicationArea = All;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = All;
                }
                field(Cargo; Rec.Cargo)
                {
                    ApplicationArea = All;
                }
                field(Sueldo; Rec.Sueldo)
                {
                    ApplicationArea = All;
                }
                //añadimos este campo para asignar un ayudante a su profesor
                field("Código profesor"; Rec."Código profesor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}