unit Platekode;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, konekt, Data.DB, Data.Win.ADODB, pomoc,
  Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls;

type
  TFPlatekode = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    ADOQuery1: TADOQuery;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    procedure pokazi ;
  end;

var
  FPlatekode: TFPlatekode;

implementation

{$R *.dfm}

procedure TFPlatekode.Button1Click(Sender: TObject);
begin
  // Adoquery1.delete
end;

procedure TFPlatekode.Button2Click(Sender: TObject);
  var kd,koda,kodaStara : string ;
      moc,napetost : integer ;
      znak : string ;
      r14min,r14sr,r14max : single ;
      r24min,r24sr,r24max : single ;
      r23min,r23sr,r23max : single ;
      rskupmin,rskupsr,rskupmax : single ;
      upreboj : integer ;
      stEtal : string ;

      function prev(imes: string) : single ;
      begin
        if adoquery1.fieldbyname(imes).isnull then result := -1
          else result := adoquery1.fieldbyname(imes).value
      end;
begin
  kd := '19.18484.002' ;
  koda := Koda18(kd) ;
  if AdoQuery1.locate('kodaEgo',kd,[]) then
  begin
    kodaStara := Adoquery1.Fieldbyname('KodaStara').asstring ;
    moc := Adoquery1.Fieldbyname('moc').value ;
    napetost := Adoquery1.Fieldbyname('napetoat').value ;
    znak := Adoquery1.Fieldbyname('ZnakIzmnap').asstring ;
    r14min := prev('R14min') ;
    r14sr := prev('R14sr') ;
    r14max := prev('R14max');
    r24min := prev('R24min') ;
    r24sr := prev('R24sr') ;
    r24max := prev('R24max') ;
    r23min := prev('R23min') ;
    r23sr := prev('R23sr') ;
    r23max := prev('R23max') ;
    rskupmin := prev('Rskupmin') ;
    rskupsr := prev('Rskupsr') ;
    rskupmax := prev('Rskupmax');
    upreboj := Adoquery1.Fieldbyname('upreboj').value ;
    stEtal := Adoquery1.Fieldbyname('StevEtalona').asstring ;

    Adoquery1.Append ;
    Adoquery1.Fieldbyname('KodaEgo').value := koda ;
    Adoquery1.Fieldbyname('KodaStara').value := kodaStara ;
    Adoquery1.Fieldbyname('moc').value := moc;
    Adoquery1.Fieldbyname('napetoat').value := napetost ;
    Adoquery1.Fieldbyname('ZnakIzmnap').value := znak ;
    if r14min >= 0 then Adoquery1.Fieldbyname('R14min').value := r14min;
    if r14sr >= 0 then Adoquery1.Fieldbyname('R14sr').value := r14sr ;
    if r14max >= 0 then Adoquery1.Fieldbyname('R14max').value := r14min ;
    if r24min >= 0 then Adoquery1.Fieldbyname('R24min').value := r24min;
    if r24sr >= 0 then Adoquery1.Fieldbyname('R24sr').value := r24sr;
    if r24max >= 0 then Adoquery1.Fieldbyname('R24max').value := r24max ;
    if r23min >= 0 then Adoquery1.Fieldbyname('R23min').value := r23min ;
    if r23sr >= 0 then Adoquery1.Fieldbyname('R23sr').value := r23sr ;
    if r23max >= 0 then Adoquery1.Fieldbyname('R23max').value := r23max ;
    if rskupmin >= 0 then Adoquery1.Fieldbyname('Rskupmin').value := rskupmin;
    if rskupsr >= 0 then Adoquery1.Fieldbyname('Rskupsr').value := rskupsr;
    if rskupmax >= 0 then Adoquery1.Fieldbyname('Rskupmax').value := rskupmax;
    Adoquery1.Fieldbyname('upreboj').value := upreboj ;
    Adoquery1.Fieldbyname('StevEtalona').value := stEtal ;
    adoquery1.Post ;
  end else ShowMessage('Nisem našel kode')
end;

procedure TFPlatekode.pokazi ;
begin
  Adoquery1.sql.clear ;
  Adoquery1.SQL.Add('select * from akpKode') ;
  Adoquery1.Open ;
  ShowModal ;
  Adoquery1.Close ;
end;

end.
