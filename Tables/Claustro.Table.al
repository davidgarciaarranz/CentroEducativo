table 50115 Claustro
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Código profesor"; Code[2])
        {
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(2; "Nombre"; Text[30])
        {
            NotBlank = true;
        }
        field(3; "Dirección"; Text[50]) { }
        field(4; "Fecha contr."; Date) { }
        field(5; "Num. ayud."; Integer)
        {
            InitValue = 0;
            //calculamos el num de ay asignandolos de la tabla personal
            FieldClass = FlowField;
            CalcFormula = count(Personal where("Código profesor" = field("Código profesor"),
            Cargo = const('Ayudante')));
            Editable = false;
        }
        field(6; "Sueldo"; Decimal)
        {
            MinValue = 0;
            DecimalPlaces = 2 : 2;
        }
        field(7; "Código tutor"; Code[2])
        {
        }
        field(8; "Codigo dept."; Code[4])
        {
            NotBlank = true;
            TableRelation = Departamentos;
        }
        //filtro para días
        field(9; "Filtro dias"; Text[11])
        {
            FieldClass = FlowFilter;
        }
        //campo que cuenta las clases de cada profesor
        field(10; "Número clases"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Clases where("Código profesor" = field("Código profesor"),
            "Día" = field("Filtro dias")));
        }
    }

    keys
    {
        key(PK; "Código profesor")
        {
            Clustered = true;
        }
        key(SK; Nombre, "Dirección")
        {

        }
    }

    fieldgroups
    {
        fieldgroup(Desplegable; "Código profesor", Nombre) { }
    }
}