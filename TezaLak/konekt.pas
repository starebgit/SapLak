unit konekt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB;

type
  TFkonekt = class(TForm)
    ADOConnection1: TADOConnection;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fkonekt: TFkonekt;

implementation

{$R *.dfm}

procedure TFkonekt.FormCreate(Sender: TObject);
  var dir : string ;
begin
  dir := ExtractfilePath(application.ExeName) ;
  AdoConnection1.connectionString := 'FILE NAME=' + dir + 'uporn.udl';
end;

end.
