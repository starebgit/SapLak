unit spirala;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, pomoc, konekt;

type
  TFspirala = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    ADOQuery1: TADOQuery;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    Procedure pogled ;
  end;

var
  Fspirala: TFspirala;

implementation

{$R *.dfm}

uses sap;

procedure TFspirala.Button1Click(Sender: TObject);
var stevec,j : Integer ;
      srz,odl,opr,nazivp,kd,idstr : string ;
      merit,spmeja,zgmeja : single ;
      dd,dat : TdateTime ;
      b1 : boolean ;
      list : Tlist ;
      pp : ^Listamer ;
      listkr : TstringList ;
      pnap : integer ;

begin
  while not Adoquery1.eof do
  begin
    // if (Adoquery1.FieldByName('prenos').isnull) and (not Adoquery1.FieldByName('prenosNapaka').isnull) then
     begin
       pnap := Adoquery1.FieldByName('prenosNapaka').asinteger ;
     //  if pnap > 4 then
       begin
         merit := Adoquery1.FieldByName('UpornostIzmerjena').value ;
         spmeja := Adoquery1.FieldByName('UpornostMin').value ;
         zgmeja := Adoquery1.FieldByName('UpornostMax').value ;
         if (merit >= spmeja) and (merit <= zgmeja) then odl := 'A' else odl := 'R' ;

         dd := Adoquery1.FieldByName('èas').value ;
         kd := Adoquery1.FieldByName('koda').Value ;
         dat := NizToDatum('01.01.2012') ;
         idstr := '' ;
         srz := Fsap.GetKonSarza(kd,idstr,dat) ;
         if srz <> '' then
         begin
           opr := Fsap.GetOperac(srz) ;
          // ShowMessage(kd + '/' +srz) ;
           nazivp := 'Spi ' ;
           sleep(100) ;

           inc(stevec) ;
           list := tlist.Create ;
           new(pp) ;
           pp^.merit := merit ;
           pp^.odlok := odl ;
           list.Add(pp) ;
           listkr := TstringList.create ;
           Fsap.Getkarakt(srz,opr,listkr) ;
           if Fsap.zapis(srz,opr,odl,nazivp,dd,list,listkr) then
           begin
             adoquery1.Edit ;
             Adoquery1.FieldByName('prenos').Value := 1 ;
             Adoquery1.FieldByName('prenosnapaka').value := NULL ;
             Adoquery1.Post ;
           end;
           listkr.Free ;
           dispose(pp) ;
           list.Free ;
         end;
       end ;
     end;
    Adoquery1.Next ;
  end;
  ShowMessage('Prepis konèan') ;
end;

procedure TFspirala.Button2Click(Sender: TObject);
begin
  while Not Adoquery1.eof do
  begin
    Adoquery1.Edit ;
    Adoquery1.FieldByName('prenos').Value := NULL ;
    Adoquery1.FieldByName('prenosNapaka').Value := 5 ;
    Adoquery1.post ;
    Adoquery1.Next ;
  end;
end;

procedure TFspirala.Button3Click(Sender: TObject);
  var kd,srz,idstr : string ;
      dat : TdateTime ;
      st : Integer ;
begin
  kd := Adoquery1.fieldbyname('koda').value ;
  dat := NizToDatum('01.01.2012') ;
  idstr := '' ;
  srz := Fsap.GetKonSarza(kd,idstr,dat) ;
  st := Fsap.GetStTock(srz) ;
  showmessage(IntTostr(st)) ;
end;

procedure TFspirala.Button4Click(Sender: TObject);
begin
  adoquery1.Edit ;
 // Adoquery1.FieldByName('stroj').Value := 30;
  Adoquery1.FieldByName('prenos').Value := 1 ;
  Adoquery1.FieldByName('prenosnapaka').value := NULL ;
  Adoquery1.Post ;
end;

Procedure TFSpirala.pogled ;
begin
  Adoquery1.sql.Clear ;
  Adoquery1.SQL.Add('select * from meritve where (prenos IS NULL) and èas > ''2020-01-01''') ;
 // Adoquery1.SQL.Add('select * from meritve where  (èas > ''2021-12-01'') ') ;
  Adoquery1.Open ;
  ShowModal
end;


end.
