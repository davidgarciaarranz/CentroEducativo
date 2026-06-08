table 50112 Clases
{
    DataClassification = ToBeClassified;
    LookupPageId = "Clases List";
    DrillDownPageId = "Clases List";

    fields
    {
        field(1; "Codigo curso"; Code[3])
        {
            NotBlank = true;
            TableRelation = Cursos;
        }
        field(2; "Sección"; Text[2])
        {
            NotBlank = true;
            //TableRelation = Matriculas;
        }
        field(3; "Día"; Text[10])
        {

        }
        field(4; "Hora"; Time)
        {

        }
        field(5; "Edificio"; Text[2])
        {

        }
        field(6; "Despacho"; Integer)
        {
            MinValue = 0;
        }
        field(7; "Código profesor"; Code[2])
        {
            TableRelation = Claustro;
        }
    }

    keys
    {
        key(PK; "Codigo curso", "Sección")
        {
            Clustered = true;
        }
        key(SK; "Día")
        {

        }
    }
    fieldgroups
    {
        fieldgroup(Desplegable; "Codigo curso", Sección, Día, Hora) { }
    }
}