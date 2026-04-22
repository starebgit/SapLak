unit samoti;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, pomoc,sap, ComObj, konekt;

const
  MKAR = 10 ;
type
  elsrz = record
     koda : string ;
     sarza : string ;
     oper : string ;
     listkar : array[1..MKAR] of string ;
  end;
  TFsamoti = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    ADOQuery1: TADOQuery;
    Button1: TButton;
    Edit1: TEdit;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    procedure PisiLog(logtxt : string) ;
  public
    Procedure pogled ;
  end;

var
  Fsamoti: TFsamoti;

implementation

{$R *.dfm}


procedure TFsamoti.Button1Click(Sender: TObject);
  var list : Tlist ;
      srz,odl,opr,nazivp,kd,idstr : string ;
      merit,spmeja,zgmeja : single ;
      dd,dat : TdateTime ;
      b1 : boolean ;
      stevec,i,prn : integer ;
      pp : ^listamer ;
      kd1,kd2,kdd : string ;
      listsrz : tlist ;
      ps : ^elsrz ;
      listkr : TstringList ;
      kk : integer ;

   procedure Addmer(pl,pld,plz : string) ;
   begin
       merit := Adoquery1.FieldByName(pl).value ;
       if round(10*merit) > 0  then
       begin
         spmeja := Adoquery1.FieldByName(pld).value ;
         zgmeja := Adoquery1.FieldByName(plz).value ;
         if (merit >= spmeja) and (merit <= zgmeja) then odl := 'A' else odl := 'R' ;
         new(pp) ;
         pp^.merit := merit ;
         pp^.odlok := odl ;
         list.Add(pp) ;
       end;
   end;

   function PreveriSrz(kd : string) : string ;
     var jj : integer ;
          sr : string ;
   begin
     sr := '' ;
     for jj := 0 to listSrz.Count-1 do
     begin
        ps := ListSrz[jj] ;
        if ps^.koda = kd then sr := ps^.sarza ;
     end;
     result := sr ;
   end;

   procedure PreveriOp(srz : string; var opr : string; var ListKr : TstringList)  ;
     var jj,kk : integer ;
          sr : string ;
   begin
     opr := '' ;
     for jj := 0 to listSrz.Count-1 do
     begin
        ps := ListSrz[jj] ;
        if (ps^.sarza = srz) and (ps^.oper <> '') then
        begin
          opr := ps^.oper  ;
          for kk := 1 to MKAR do
             if ps^.listkar[kk] <> '' then  listkr.Add(ps^.listkar[kk])
        end;
     end;

   end;

   procedure Vpisop(srz,opr : string; Listkr : TstringList ) ;
     var jj,kk : integer ;
   begin
     for jj := 0 to listSrz.Count-1 do
     begin
        ps := ListSrz[jj] ;
        if (ps^.sarza = srz) then
        begin
          ps^.oper := opr ;
          for kk := 0 to listkr.Count-1  do ps^.listkar[kk+1] := listkr[kk]
        end;
     end;
   end;
begin
  listSrz := Tlist.Create ;
  while not Adoquery1.eof do
  begin
    // if Adoquery1.FieldByName('prenos').isnull then

       list := tlist.Create ;
       Addmer('R14Izmerjena','R14Min','R14Max') ;
       Addmer('R24Izmerjena','R24Min','R24Max') ;
       Addmer('R23Izmerjena','R23Min','R23Max') ;

       dd := Adoquery1.FieldByName('èas').value ;
       kd := Adoquery1.FieldByName('koda').Value ;
       if copy(kd,1,3) = '00.' then
       begin
         kd1 := copy(kd,4,2) + kd[8] ;
         kd2 := copy(kd,9,7) ;
         kdd := '0018.' + kd1 + kd2 ;
         try
           Adoquery1.edit ;
           Adoquery1.FieldByName('koda').Value := kdd  ;
           Adoquery1.post ;
         except
         end ;
         kd := kdd ;
       end else
       begin
         if copy(kd,6,2) = '00' then
         begin
           kd1 := copy(kd,1,5) ;
           kd2 := copy(kd,8,8) ;
           kdd := '00' + kd1 + kd2 ;
           try
             Adoquery1.edit ;
             Adoquery1.FieldByName('koda').Value := kdd  ;
             Adoquery1.post ;
           except
           end ;
           kd := kdd
         end ;
      end; ;
      if  Adoquery1.FieldByName('Prenosnapaka').isnull then  prn := 0
        else prn :=  Adoquery1.FieldByName('Prenosnapaka').Value  ;
      if prn >= 0 then
      begin
        srz := preveriSrz(kd) ;
        if srz = '' then
        begin
           dat := NizToDatum('01.01.2012') ;
         //  idstr := '202-Keramika upornost' ;
           idstr := 'upornost' ;
           srz := Fsap.GetKonSarza(kd,idstr,dat) ;
           {if srz = '' then
           begin
             idstr := '201-Montaža_upornost' ;
             srz := Fsap.GetKonSarza(kd,idstr,dat) ;
           end ;   }
           if srz <> '' then
           begin
             new(ps) ;
             ps^.sarza := srz ;
             ps^.koda := kd ;
             ps^.oper := '' ;
             for kk := 1 to MKAR do ps^.listkar[kk] := '' ;
             Listsrz.Add(ps) ;
           end ;
        end ;
         // srz := edit1.Text ;
         // srz := '790000054494' ;
        if srz <> '' then
        begin
           listkr := TstringList.create ;
           preveriOp(srz,opr,listkr) ;
           if opr = '' then
           begin
             opr := Fsap.GetOperac(srz) ;
             Fsap.Getkarakt(srz,opr,listkr) ;
             vpisOp(srz,opr,listkr) ;
           end ;
           odl := 'A' ;
          // ShowMessage(kd + '/' +srz) ;
           nazivp := 'LINIJA 180 ' ;
           sleep(400) ;

           inc(stevec) ;
         //  ShowMessage(IntTostr(listkr.Count)) ;
           if listkr.count > 0 then
           begin
             if Fsap.zapis(srz,opr,odl,nazivp,dd,list,listkr) then
             begin
               try
                 adoquery1.Edit ;
                 Adoquery1.FieldByName('prenos').Value := 1 ;
                 Adoquery1.FieldByName('prenosnapaka').value := NULL ;
                 Adoquery1.Post ;
               except
                on E: Exception do
                begin
                  PisiLog(e.ClassName + ' / ' + e.Message) ;
                end ;
               end ;
             end else PisiLog('nisem mogel zapisati');
           listkr.Free ;
           end ;
         end else PisiLog(kd + ' ni bilo šarže')
       end else pisiLog('prenos napake');;
       for i := 0 to (list.Count - 1) do
       begin
         pp := list[i];
         Dispose(pp);
       end;
       list.Free ;
     Adoquery1.Next ;
  end;
  for i := 0 to listSrz.Count - 1 do
  begin
    ps := listSrz[i];
    Dispose(ps);
  end;
  listSrz.Free ;
  ShowMessage('Prepis konèan') ;
end;

procedure TFsamoti.Button2Click(Sender: TObject);
 var kd,srz,idstr : string ;
      dat : TdateTime ;
      st : Integer ;
begin
  kd := Adoquery1.fieldbyname('koda').value ;
  dat := NizToDatum('01.01.2012') ;
 // idstr := '202-Keramika upornost' ;
  idstr := 'upornost' ;
  srz := Fsap.GetKonSarza(kd,idstr,dat) ;
 // srz := '790000054494' ;
  st := Fsap.GetStTock(srz) ;
  showmessage(IntTostr(st)) ;
end;

procedure TFsamoti.Button3Click(Sender: TObject);
  var kd : string ;
      ds,dt : TdateTime ;
begin
{
  Adoquery1.First ;
  while Not adoquery1.Eof do
  begin
    kd := Adoquery1.fieldbyname('koda').value ;
    if(trim(kd) = '0012.142.002/00') or (trim(kd) = '12.18102.003/00') then
    begin
      adoquery1.Edit ;
      Adoquery1.FieldByName('prenos').Value := 1 ;
      Adoquery1.FieldByName('prenosnapaka').value := NULL ;
      Adoquery1.Post ;
    end;
    adoquery1.Next ;
  end;
  }
  {
  dt := StrTodate('10.03.2021') ;
  ds := StrTodate('11.03.2021') ;
  adoquery1.sql.Clear ;
 // Adoquery1.SQL.Add('select * from Akpmeritve where  (èas >= :DT) and ( èas < :DS) and (koda = ''0018.180.102/00'')') ;
  Adoquery1.SQL.Add('select * from Akpmeritve where  (èas >= :DT) and ( èas < :DS) ') ;
  Adoquery1.Parameters[0].value := dt ;
  Adoquery1.Parameters[0].name := 'DT' ;
  Adoquery1.Parameters[1].value := ds ;
  Adoquery1.Parameters[1].name := 'DS' ;
 // Adoquery1.Parameters[1].value := lin ;
 // Adoquery1.Parameters[1].name := 'LIN' ;
  Adoquery1.Open ;   }
    adoquery1.Edit ;
 // Adoquery1.FieldByName('stroj').Value := 30;
  Adoquery1.FieldByName('prenos').Value := 1 ;
  Adoquery1.FieldByName('prenosnapaka').value := NULL ;
  Adoquery1.Post ;
end;

procedure TFsamoti.Button4Click(Sender: TObject);
  var dt,ds : Tdatetime ;
      lin,ii,j,k,np : integer ;
      xx,x1,x2 : single ;
      excel : variant ;
begin
  excel := GetActiveOLEObject(Excelapp);
  dt := StrTodate('01.03.2021') ;
  //ds := StrTodate('01.01.2021') ;
  for j := 1 to 31 do
  begin
     ds := dt + 1 ;
 // for lin := 1 to 8 do
 // begin
  adoquery1.sql.Clear ;
  Adoquery1.SQL.Add('select * from Akpmeritve where  (èas >= :DT) and ( èas < :DS) and (koda = ''0018.145.102/00'')') ;
  Adoquery1.Parameters[0].value := dt ;
  Adoquery1.Parameters[0].name := 'DT' ;
  Adoquery1.Parameters[1].value := ds ;
  Adoquery1.Parameters[1].name := 'DS' ;
 // Adoquery1.Parameters[1].value := lin ;
 // Adoquery1.Parameters[1].name := 'LIN' ;
  Adoquery1.Open ;
  Adoquery1.First ;
  ii := 0  ;
  np := 0 ;
  while not adoquery1.eof do
  begin
    k := 0 ;
    xx := Adoquery1.FieldByName('R14izmerjena').Value ;
    x1 := Adoquery1.FieldByName('R14min').Value ;
    x2 := Adoquery1.FieldByName('R14max').Value ;
    if (xx < x1) or (xx > x2) then  k := 1 ;

    xx := Adoquery1.FieldByName('R24izmerjena').Value ;
    x1 := Adoquery1.FieldByName('R24min').Value ;
    x2 := Adoquery1.FieldByName('R24max').Value ;
    if (xx < x1) or (xx > x2) then  k := 2 ;

    xx := Adoquery1.FieldByName('R23izmerjena').Value ;
    x1 := Adoquery1.FieldByName('R23min').Value ;
    x2 := Adoquery1.FieldByName('R23max').Value ;
    if (xx < x1) or (xx > x2) then  k := 3 ;

    xx := Adoquery1.FieldByName('UpIzmerjena').Value ;
    x1 := Adoquery1.FieldByName('UpMin').Value ;
    x2 := Adoquery1.FieldByName('UpMax').Value ;
    if (xx < x1) or (xx > x2) then  k := 4 ;
    adoquery1.Next ;
   // if k > 0 then showMessage(DateTostr(dt) + '/' + IntTostr(k)) ;
     if k > 0 then inc(np) ;

    inc(ii) ;
  end;
  excel.cells[j,1] := dt ;
  excel.cells[j,2] := ii ;
  excel.cells[j,3] := np ;
  //if ii > 0 then showMessage(DateTostr(dt) + '/' + IntTostr(ii)) ;
 // end;
  dt := dt + 1 ;
  end ;
  ShowMessage('Konec') ;

end;

Procedure TFSamoti.pogled ;
begin
  Adoquery1.sql.Clear ;
 // Adoquery1.SQL.Add('select * from Akpmeritve where (prenos IS NULL) and èas > ''2019-04-01''') ;
    Adoquery1.SQL.Add('select * from Akpmeritve where (prenos IS NULL)  and (èas > ''2020-01-01'')') ;
 //Adoquery1.SQL.Add('select * from AKPmeritve where  èas > ''2023-02-17''') ;
  Adoquery1.Open ;
  ShowModal
end;


procedure TFsamoti.PisiLog(logtxt : string) ;
  var ff : textfile ;
      imef,spom : string ;
      MyStatus: TMemoryStatus;
begin
  imef := ExtractFilePath(application.ExeName) + '\log.txt'  ;
  AssignFile(ff, imef);
  Append(ff);
  Writeln(ff, dateTimeTostr(now) + '   ' + logtxt) ;
  Flush(ff);
  CloseFile(ff);
end;
end.
