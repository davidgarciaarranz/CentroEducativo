page 50130 "Secretaria Headline"
{
    PageType = HeadlinePart;

    layout
    {
        area(Content)
        {
            group(Greeting)
            {
                field(Welcome; text001)
                {
                    ApplicationArea = All;
                }
                field(WebLink; Text002)
                {
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    begin
                        //Message('Bienvenido');
                        Hyperlink('https://www.google.com');
                    end;
                }
            }
        }
    }
    var
        text001: Label '¡Bienvenido a la gestión del centro educativo!';
        Text002: Label
          '<qualifier>Titulo</qualifier><payload>Visita nuestra <emphasize>página web</emphasize></payload>';
}
