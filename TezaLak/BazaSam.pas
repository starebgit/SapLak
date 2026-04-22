unit BazaSam;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, konekt;

type
  TFBazaSam = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    ADOQuery1: TADOQuery;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure pogled ;
  end;

var
  FBazaSam: TFBazaSam;

implementation

{$R *.dfm}


procedure TFBazaSam.Button1Click(Sender: TObject);
  var ii : Integer ;
      kd,kds,ozn,kodan1,kodan2,kodaN3 : string ;
      moc,nap,mocN1,rn1,rn1min,rn1max,preb : single ;
      mocN2,rn2,rn2min,rn2max : single ;
      mocN3,rn3,rn3min,rn3max : single ;
begin
  {for ii := 0 to Adoquery1.fields.count-1 do
  begin
    if Adoquery1.fields[ii].Datatype = ftFloat then
      ShowMessage(Adoquery1.fields[ii].FieldName) ;
  end; }
  kd := Adoquery1.FieldByName('koda').asstring ;
  kd := copy(kd,3,16) ;
  kd := '99' + kd ;
  kds := Adoquery1.FieldByName('kodastara').asstring ;
  ozn := Adoquery1.FieldByName('oznaka').asstring ;
  moc := Adoquery1.FieldByName('moc').asfloat  ;
  nap := Adoquery1.FieldByName('napetost').asfloat  ;
  kodan1 := Adoquery1.FieldByName('KodaN1').asstring  ;
  mocN1 := Adoquery1.FieldByName('mocN1').asfloat  ;
  rn1 := Adoquery1.FieldByName('UpornostN1').asfloat  ;
  rn1min := Adoquery1.FieldByName('UpornostN1Min').asfloat  ;
  rn1max := Adoquery1.FieldByName('UpornostN1Max').asfloat  ;
  kodan2 := Adoquery1.FieldByName('KodaN2').asstring  ;
  mocN2 := Adoquery1.FieldByName('mocN2').asfloat  ;
  rn2 := Adoquery1.FieldByName('UpornostN2').asfloat  ;
  rn2min := Adoquery1.FieldByName('UpornostN2Min').asfloat  ;
  rn2max := Adoquery1.FieldByName('UpornostN2Max').asfloat  ;
  kodan3 := Adoquery1.FieldByName('KodaN3').asstring  ;
  mocN3 := Adoquery1.FieldByName('mocN3').asfloat  ;
  rn3 := Adoquery1.FieldByName('UpornostN3').asfloat  ;
  rn3min := Adoquery1.FieldByName('UpornostN3Min').asfloat  ;
  rn3max := Adoquery1.FieldByName('UpornostN3Max').asfloat  ;
  preb := Adoquery1.FieldByName('Upreboj').asfloat  ;

  Adoquery1.Append ;
  Adoquery1.FieldByName('koda').asstring := kd ;
  Adoquery1.FieldByName('kodastara').asstring := kds;
  Adoquery1.FieldByName('oznaka').asstring := ozn  ;
  Adoquery1.FieldByName('moc').asfloat := moc  ;
  Adoquery1.FieldByName('napetost').asfloat := nap ;
  Adoquery1.FieldByName('KodaN1').asstring := kodaN1 ;
  Adoquery1.FieldByName('mocN1').asfloat := mocN1 ;
  Adoquery1.FieldByName('UpornostN1').asfloat := rn1 ;
  Adoquery1.FieldByName('UpornostN1Min').asfloat := rn1min  ;
  Adoquery1.FieldByName('UpornostN1Max').asfloat := rn1max ;
  Adoquery1.FieldByName('KodaN2').asstring := kodaN2  ;
  Adoquery1.FieldByName('mocN2').asfloat := mocN2 ;
  Adoquery1.FieldByName('UpornostN2').asfloat := rn2 ;
  Adoquery1.FieldByName('UpornostN2Min').asfloat := rn2min  ;
  Adoquery1.FieldByName('UpornostN2Max').asfloat := rn2max ;
  Adoquery1.FieldByName('KodaN3').asstring := kodan3 ;
  Adoquery1.FieldByName('mocN3').asfloat := mocN3 ;
  Adoquery1.FieldByName('UpornostN3').asfloat := rn3  ;
  Adoquery1.FieldByName('UpornostN3Min').asfloat := rn3min  ;
  Adoquery1.FieldByName('UpornostN3Max').asfloat := rn3max  ;
  Adoquery1.FieldByName('Upreboj').asfloat := preb  ;
  Adoquery1.Post ;
end;

Procedure TFBazaSam.pogled ;
begin
  Adoquery1.sql.Clear ;
  Adoquery1.SQL.Add('select * from AkpKodeSamot') ;
  Adoquery1.Open ;
  ShowModal
end;

end.
