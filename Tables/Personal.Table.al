table 50113 Personal
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Código personal"; Code[3])
        {
            DataClassification = ToBeClassified;
            NotBlank = true;

        }
        field(2; "Nombre"; Text[30])
        {
            NotBlank = true;
        }
        field(3; "Cargo"; Text[20]) { }
        field(4; "Sueldo"; Decimal)
        {
            MinValue = 0;
            DecimalPlaces = 2 : 2;
        }
        field(5; "Código profesor"; Code[2]) //para saber si es ayudante o no
        {
            TableRelation = Claustro;
        }
    }

    keys
    {
        key(PK; "Código personal")
        {
            Clustered = true;
        }
        key(SK; Cargo)
        {

        }
    }
}