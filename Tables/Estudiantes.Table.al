table 50114 Estudiantes
{
    DataClassification = ToBeClassified;

    LookupPageId = "Estudiantes List";
    DrillDownPageId = "Estudiantes List";

    fields
    {
        field(1; "Código estudiante"; Code[3])
        {
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(2; "Nombre"; Text[30])
        {
            NotBlank = true;
        }
        field(3; "Sexo"; Enum Sexo) { }
        field(4; "Dirección"; Text[50]) { }
        field(5; "Teléfono"; Text[9]) { }
        field(6; "Fecha nac."; Date) { }
        field(7; "Código tutor"; Code[2])
        {
            TableRelation = Claustro;
        }
    }

    keys
    {
        key(PK; "Código estudiante")
        {
            Clustered = true;
        }
        key(SK; Nombre, "Dirección")
        {

        }
    }
    fieldgroups
    {
        fieldgroup(Desplegable; "Código estudiante", Nombre, Sexo) { }
    }
}