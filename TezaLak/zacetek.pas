unit zacetek;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Data.Win.ADODB,
  SAPFunctionsOCX_TLB, Vcl.OleCtrls, SAPLogonCtrl_TLB;

type
  TFzacetek = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    //procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    //procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
  private

  public
    { Public declarations }
  end;

var
  Fzacetek: TFzacetek;

implementation

{$R *.dfm}

uses lak, spirala, samoti, BazaSam, Platekode;







procedure TFzacetek.Button3Click(Sender: TObject);
begin
  Flak.pogled ;
end;

procedure TFzacetek.Button4Click(Sender: TObject);
begin
  Fspirala.pogled
end;

procedure TFzacetek.Button5Click(Sender: TObject);
begin
  Application.Terminate
end;

procedure TFzacetek.Button6Click(Sender: TObject);
begin
  Fsamoti.pogled ;
end;

procedure TFzacetek.Button7Click(Sender: TObject);
begin
   FbazaSam.pogled ;
end;

procedure TFzacetek.Button8Click(Sender: TObject);
begin
  FPlateKode.pokazi ;
end;

procedure TFzacetek.FormActivate(Sender: TObject);
begin
   //edit1.Text := '790000050657' ;
   //edit2.Text := '790000050658' ;
   ReportMemoryLeaksOnShutdown := true ;
end;




end.
