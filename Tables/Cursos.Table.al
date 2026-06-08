table 50110 Cursos
{
    DataClassification = ToBeClassified;
    Caption = 'Cursos';

    LookupPageId = "Cursos List";
    DrillDownPageId = "Cursos List";

    fields
    {
        field(1; "Codigo curso"; Code[3])
        {
            NotBlank = true;
            //TableRelation = Clases;
        }
        field(2; "Nombre Curso"; Text[30])
        {
            NotBlank = true;
        }
        field(3; "Desc. curso"; Text[30]) { }
        field(4; "Créditos"; Integer)
        {
            InitValue = 0;
        }
        field(5; Tarifa; Decimal)
        {
            MinValue = 0;
            DecimalPlaces = 2 : 2;
        }
        field(6; "Codigo dept."; Code[4])
        {
            TableRelation = Departamentos;
        }
    }

    keys
    {
        key(PK; "Codigo curso")
        {
            Clustered = true;
        }
        key(SK1; "Nombre Curso") { }
    }
    fieldgroups
    {
        fieldgroup(Desplegable; "Codigo curso", "Nombre Curso") { }
    }
}
