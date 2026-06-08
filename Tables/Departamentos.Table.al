table 50111 Departamentos
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Codigo dept."; Code[4])
        {
            NotBlank = true;
        }
        field(2; "Edificio"; Text[2]) { }
        field(3; Despacho; Integer)
        {
            MinValue = 0;
        }
        field(4; "Código director"; Code[2])
        {
            TableRelation = Claustro;
        }
        field(5; "Promedio Tarifas"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average(Cursos.Tarifa where("Codigo dept." = field("Codigo dept.")));
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "Codigo dept.")
        {
            Clustered = true;
        }
        key(SK; Despacho)
        {

        }
    }

    fieldgroups
    {
        fieldgroup(Desplegable; "Codigo dept.", Edificio, Despacho) { }
    }
}