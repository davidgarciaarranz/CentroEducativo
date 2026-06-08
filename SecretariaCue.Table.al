table 50120 "Secretaria Cue"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Estudiantes Hombres"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Estudiantes where(Sexo = const("M")));
        }
        field(3; "Estudiantes Mujeres"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Estudiantes where(Sexo = const("F")));
        }
        field(4; "Num Matriculas"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Matriculas);
        }
    }

    keys
    {
        key(PK; PrimaryKey)
        {
            Clustered = true;
        }
    }
}
