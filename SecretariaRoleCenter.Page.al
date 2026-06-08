page 50131 "Secretaria Role Center"
{
    PageType = RoleCenter;
    Caption = 'Secretaría/Admin. Role Center';

    layout
    {
        area(RoleCenter)
        {
            part(Headline; "Secretaria Headline")
            {
                ApplicationArea = All;
            }
            part(Cues; "Secretaria Cue")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(PersonalYAlumnos)
            {
                Caption = 'Personal y Alumnos';

                action(Profesores)
                {
                    ApplicationArea = All;
                    Caption = 'Profesores';
                    RunObject = page "Claustro List";
                }
                action(Alumnos)
                {
                    ApplicationArea = All;
                    Caption = 'Alumnos';
                    RunObject = page "Estudiantes List";
                }
                action(PAS)
                {
                    ApplicationArea = All;
                    Caption = 'PAS';
                    RunObject = page "Personal List";
                }
            }


        }
        area(Embedding)
        {
            action(Cursos)
            {
                ApplicationArea = All;
                Caption = 'Cursos';
                RunObject = page "Cursos List";
            }
            action(Clases)
            {
                ApplicationArea = All;
                Caption = 'Clases';
                RunObject = page "Clases List";
            }
            action(Departamentos)
            {
                ApplicationArea = All;
                Caption = 'Departamentos';
                RunObject = page "Departamentos List";
            }
            action(Matriculas)
            {
                ApplicationArea = All;
                Caption = 'Matrículas';
                RunObject = page "Matriculas List";
            }
        }
    }
}
profile "Centro Secretaría"
{
    Caption = 'Centro Secretaría';
    ProfileDescription = 'Perfil de prueba de la práctica 4';
    RoleCenter = "Secretaria Role Center";
}