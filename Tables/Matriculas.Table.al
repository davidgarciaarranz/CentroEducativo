table 50116 Matriculas
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Código curso"; Code[3])
        {
            NotBlank = true;
            TableRelation = Cursos;
        }
        field(2; "Sección"; Text[2])
        {
            NotBlank = true;
            TableRelation = Clases."Sección" WHERE("Codigo curso" = FIELD("Código curso"));
        }
        field(3; "Código estudiante"; Code[3])
        {
            NotBlank = true;
            TableRelation = Estudiantes;
        }
        field(4; "Fecha matric."; Date)
        {
            NotBlank = true;
        }
        field(5; "Hora matric."; Time)
        {
            NotBlank = true;
        }
    }

    keys
    {
        key(PK; "Código curso", "Sección", "Código estudiante")
        {
            Clustered = true;
        }
        key(SK1; "Fecha matric.", "Hora matric.")
        {

        }
    }
}