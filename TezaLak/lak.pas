unit lak;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls,pomoc, konekt;

type
  TFlak = class(TForm)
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
  Flak: TFlak;

implementation

{$R *.dfm}

uses sap;

procedure TFlak.Button1Click(Sender: TObject);
 var stevec,fi : Integer ;
      srz,odl,opr,nazivp,kd,idstr : string ;
      merit : single ;
      dd,dat : TdateTime ;
      b1 : boolean ;
      list : Tlist ;
      pp : ^Listamer ;
      listkr : TstringList ;
      mrm : integer ;
begin
  while not Adoquery1.eof do
  begin
     if Adoquery1.FieldByName('prenos').isnull then
     begin
       fi := Adoquery1.FieldByName('premer').value ;
      // if fi = 145 then srz := edit1.Text else srz := edit2.Text ;
       b1 := Adoquery1.FieldByName('MasaLakOK').value ; ;
       if b1  then odl := 'A' else odl := 'R' ;
       merit := Adoquery1.FieldByName('Masalak').value ;
       dd := Adoquery1.FieldByName('èas').value ;
       kd := Adoquery1.FieldByName('koda').Value ;
       dat := NizToDatum('01.01.2017') ;
       mrm := Adoquery1.FieldByName('MerilnoMesto').Value ;
       if mrm = 2 then idstr := '201-SPC-Lak' else idstr := '202-SPC-Lak';
       srz := Fsap.GetKonSarza(kd,idstr,dat) ;
       opr := Fsap.GetOperac(srz) ;
     //  ShowMessage(srz) ;
       nazivp := 'Lak ' ;
       sleep(200) ;

       inc(stevec) ;
       list := tlist.Create ;
       new(pp) ;
       pp^.merit := merit ;
       pp^.odlok := odl ;
       list.Add(pp) ;
       listkr := TstringList.Create ;
       Fsap.Getkarakt(srz,opr,listkr) ;if Fsap.zapis(srz,opr,odl,nazivp,dd,list,listkr) then
       begin
         adoquery1.Edit ;
         Adoquery1.FieldByName('prenos').Value := 1 ;
         Adoquery1.FieldByName('prenosnapaka').value := NULL ;
         Adoquery1.Post ;
       end ;
       dispose(pp) ;
       listkr.Free ;
       list.Free ;
     end;
     Adoquery1.Next ;
  end;
  ShowMessage('Prepis konèan')
end;

Procedure TFLak.pogled ;
begin
  Adoquery1.sql.Clear ;
 // Adoquery1.SQL.Add('select * from Tmlmeritve where  èas > ''2022-01-01''') ;
 // Adoquery1.SQL.Add('select * from Tmlmeritve where (prenos IS NULL) and (not prenosnapaka IS NULL) AND èas > ''2019-01-01''') ;
 Adoquery1.SQL.Add('select * from Tmlmeritve where (prenos IS NULL) AND èas > ''2019-01-01''') ;
  Adoquery1.Open ;
  ShowModal ;
end;


end.
