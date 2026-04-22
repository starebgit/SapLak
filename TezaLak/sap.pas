unit sap;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, SAPFunctionsOCX_TLB, Vcl.OleCtrls,
  SAPLogonCtrl_TLB, PrijavaSap,deklar,pomoc;

type
  listamer = record
    merit : single ;
    odlok : string ;
  end ;
  TFSap = class(TForm)
    SAPLogonControl1: TSAPLogonControl;
    SAPFunctions1: TSAPFunctions;
  private
    connection : variant ;
    prija : Tprijava ;
    plant : string ;
    procedure Prijava(var connection : variant) ;
  //  function Getmat(mt,opr : string) : string ;
    Function SarzaKontrol(tab: variant) : boolean ;
  public
    function GetKonsarza(kd,idstr : string; dat : TdateTime) : string;
    function GetOperac(srz : string) : string ;
    function Zapis(srz,opr,odl,nazivp: string; dd : TdateTime;list : tlist;listkar : TstringList) : boolean  ;
    function GetStTock(srz : string) : Integer ;
    procedure Getkarakt(srz,opr : string; var listkar : TstringList) ;
  end;

var
  FSap: TFSap;

implementation

{$R *.dfm}


function TFSap.GetKonsarza(kd,idstr : string; dat : TdateTime) : string;
  var funct,funct1,tabc : variant ;
      j,ll : integer ;
      mat,tx : string ;
      opr : string ;
      nc,ikon : integer ;
      sr,nz,sx : string ;
      insp : string ;
      tabm : variant ;
begin
   Screen.Cursor := crHourGlass ;
   Prijava(connection) ;
   sr := '' ;
   if Connection.LogOn(0,true) = true then  (* parameter "true" = SilentLogOn *)
   begin
      if kd <> '' then      // vpisana je bila koda izdelka
      begin
        nc := 1 ;
        tx := kd ;
        //opr := 'I' ;
       // mat := getmat(tx,opr) ;
        mat := koda18(tx) ;
        // pridobim listo kontrolnih šarž
        SAPFunctions1.Connection := Idispatch(Connection);
        funct := sapFunctions1.add('BAPI_INSPLOT_GETLIST');
        funct.exports('MATERIAL').value := mat ;
        funct.exports('PLANT').value := plant  ;
        funct.exports('CREAT_DAT').value := dat  ;
        funct.exports('STATUS_UD').value := ''   ;
        funct.call ;
        tabc := funct.TABLES.item('INSPLOT_LIST');
        ikon := tabc.rowcount ;
        if ikon > 0 then
        begin
          if ikon > 1 then
          begin
            for j := 1 to ikon do
            begin
              nz := tabc.value[j,12] ;
              if idstr <> '' then
              begin
                if pos(idstr,nz) >= 1 then sr := tabc.value[j,1] ;
              end else
              begin
                sx := tabc.value[j,1] ;
                SAPFunctions1.Connection := Idispatch(Connection);
                funct1 := sapFunctions1.add('BAPI_INSPLOT_GETDETAIL');
                funct1.exports('NUMBER').value := sx ;
                funct1.exports('LANGUAGE').value[1] := 5  ;
                funct1.call ;

                insp := funct1.imports('GENERAL_DATA').value[11] ;
                if insp <> '' then
                begin
                  tabm := funct1.TABLES.ITEM('SYSTEM_STATUS');
                  if SarzaKontrol(tabm) then sr := sx;
                end;
              end;
            end;
          end else sr := tabc.value[1,1] ;
        end ;
        for j := 1 to Funct.Tables.Item('INSPLOT_LIST').rowcount do Funct.Tables.Item('INSPLOT_LIST').deleterow ;
      end
   end else
     Showmessage('Prijava v SAP ni bila uspešna');
   Screen.Cursor := crDefault ;
   result := sr
end;

Function TFsap.SarzaKontrol(tab: variant) : boolean ;
  var rw : integer ;
      ii,ix  : integer ;
begin
  rw := tab.rowcount ;
  ix := 0 ;
  for ii := 1 to rw do
  begin
    if tab.value[ii,2] = 'DOPS' then inc(ix) ;
    if tab.value[ii,2] = 'LANS' then inc(ix) ;
    if tab.value[ii,2] = 'KAKK' then inc(ix) ;
    if tab.value[ii,2] = 'SERS' then ix := ix-1;
  end;
  if ix = 3 then result := true else result := false ;
end ;


// lista operacij
function TFsap.GetOperac(srz : string) : string ;
  var ii,j,ll : Integer ;
      connection,funct,funct1,tabm,tabr : variant ;
      lista : TstringList ;
      listb : TstringList ;
      mt,stx,opr : string ;
      storno : boolean ;
begin
  Screen.Cursor := crHourGlass ;
  opr := '' ;
  Prijava(connection) ;
  if Connection.LogOn(0,true) = true then  (* parameter "true" = SilentLogOn *)
  begin
      SAPFunctions1.Connection := Idispatch(Connection);
      funct1 := sapFunctions1.add('BAPI_INSPLOT_GETDETAIL');
      funct1.exports('NUMBER').value := srz ;
      funct1.exports('LANGUAGE').value[1] := 5  ;
      funct1.call ;

      // preverim ali je bila kont. šarža stronirana
      tabm := funct1.TABLES.ITEM('SYSTEM_STATUS');
      storno := false ;
      for j := 1 to tabm.rowcount do
      begin
        stx := tabm.value[j,1] ;
        if stx = 'I0224' then storno := true ;
      end;

      if storno then
      begin
        ShowMessage('Kontrolna šarža je stornirana') ;
        exit ;
      end;

      // preberem operacije in jih zapišem v list box
      SAPFunctions1.Connection := Idispatch(Connection);
      funct := sapFunctions1.add('BAPI_INSPLOT_GETOPERATIONS');
      funct.exports('NUMBER').value := srz ;
      funct.call ;
      tabr := funct.TABLES.item('INSPOPER_LIST');
      if tabr.rowcount > 0 then opr := tabr.value[1,2]
                           else opr := ''  ;
   end;
   Screen.Cursor := crDefault ;
   result := opr ;
end;

// lista karakteristik
procedure TFsap.Getkarakt(srz,opr : string; var listkar: TstringList) ;
   var tabl,funct,connection : variant ;
       i : integer ;
begin
//  Screen.Cursor := crHourGlass ;
  Prijava(connection) ;
  if Connection.LogOn(0,true) = true then  (* parameter "true" = SilentLogOn *)
  begin
      SAPFunctions1.Connection := Idispatch(Connection);
      funct := sapFunctions1.add('BAPI_INSPOPER_GETDETAIL');
      funct.exports('INSPLOT').value := srz ;
      funct.exports('INSPOPER').value := opr ;
      funct.exports('READ_INSPPOINTS').value := 'X' ;
      funct.exports('READ_CHAR_REQUIREMENTS').value := 'X' ;
      funct.call ;
      tabl := funct.TABLES.item('CHAR_REQUIREMENTS');
      for i := 1 to tabl.rowcount do listkar.add(tabl.value[i,3]) ;
   end
end;


function TFsap.Zapis(srz,opr,odl,nazivp: string; dd : TdateTime;list : tlist;listkar : TstringList) : boolean  ;
  var funct,funct1 : variant ;
      tab,tabb : variant ;
      dniz,tniz : string ;
      dt,tm,tmm :TdateTime ;
      kk,j,ll : integer ;
      stkr,skpp,stip,dbred,slabi,orod : string ;
      stmr : integer ;
      vredu : boolean ;
      mm : integer ;
      connection : variant ;
      //listkar : TstringList ;
      pp : ^listamer ;
      merit : single ;
begin
  dniz := DateTostr(dd) ;
  tmm := encodeTime(0,0,0,0) ;
  tniz := TimeTostr(dd) ;
  tm := StrToTime(tniz) ;
  replaceTime(dd,tmm) ;
  dt := dd ;
 // listkar := TstringList.Create ;
 // Getkarakt(srz,opr,listkar) ;

  Prijava(connection) ;
  if Connection.LogOn(0,true) = true then  (* parameter "true" = SilentLogOn *)
  begin
     SAPFunctions1.Connection := Idispatch(Connection);
     funct := sapFunctions1.add('BAPI_INSPOPER_RECORDRESULTS');
     funct.exports('INSPLOT').value := srz ;
     funct.exports('INSPOPER').value := opr ;
     funct.exports('INSPPOINTDATA').value(1) := srz ;
     funct.exports('INSPPOINTDATA').value(2) := opr ;
     funct.exports('INSPPOINTDATA').value(12) := nazivp ;
   //  funct.exports('INSPPOINTDATA').value(28) := merl ;
     funct.exports('INSPPOINTDATA').value(16) := dt;
     funct.exports('INSPPOINTDATA').value(17) := tm ;
     funct.exports('INSPPOINTDATA').value(18) := '3' ;
     funct.exports('INSPPOINTDATA').value(19) := plant ;
     funct.exports('INSPPOINTDATA').value(20) := 'A/R' ;
     funct.exports('INSPPOINTDATA').value(21) := 'A/R' ;
     funct.exports('INSPPOINTDATA').value(22) := odl ;
    // funct.exports('INSPPOINTDATA').value(23) := orod ;

    // stkr := Getkarakt(srz,opr) ;
    // stkr := '0050' ;
     stmr := 1 ;
     skpp := 'X' ;
     stip := '01' ;
     dbred := odl ;
     kk := 1 ;
     for kk := 1 to  list.count do
     begin
       pp := List[kk-1] ;
       merit := pp^.merit ;
       dbred := pp^.odlok ;
       stmr := kk ;
       stkr := Listkar[kk-1] ;
       funct.TABLES.Item('CHAR_RESULTS').APPENDROW.Value('INSPLOT'):= srz;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,2] := opr ;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,3] := stkr;  ;
      // Funct.Tables.Item('CHAR_RESULTS').Value[kk,25] := opom;
      // Funct.Tables.Item('CHAR_RESULTS').Value[kk,23] := merl;

       funct.TABLES.Item('SINGLE_RESULTS').APPENDROW.Value('INSPLOT'):= srz;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,2] := opr ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,3] := stkr ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,4] := stmr ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,5] := kk ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,7] := 'X' ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,8] := dt ;
       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,9] := tm ;
       // Funct.Tables.Item('SINGLE_RESULTS').Value[kk,16] := merl;

       Funct.Tables.Item('SINGLE_RESULTS').Value[kk,10] := merit ;

       funct.Tables.Item('CHAR_RESULTS').Value[kk,4] := 'X' ;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,5] := 'X' ;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,8] := dbred;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,15] := merit ;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,19] := dt;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,20] := tm ;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,21] := dt;
       Funct.Tables.Item('CHAR_RESULTS').Value[kk,22] := tm ;
     end ;
   //  listkar.Free ;
    // Funct.Tables.Item('CHAR_RESULTS').Value[kk,25] := opom ;


      if not funct.call then showmessage('Ni v redu');
      tab := funct.imports.item('RETURN');
      tabb := funct.tables.Item('RETURNTABLE') ;
      if tab.value[1] = 'E' then vredu := false else vredu := true;
  //    showMessage(tab.value) ;
      if vredu then
      begin
          SAPFunctions1.Connection := Idispatch(Connection);
          funct1 := sapFunctions1.add('BAPI_TRANSACTION_COMMIT');
          if not funct1.call then
          begin
            showMessage(Funct1.exception) ;
            result := false ;
          end  else
           result := true
      end else result := false ;
     for j := 1 to Funct.Tables.Item('CHAR_RESULTS').rowcount do Funct.Tables.Item('CHAR_RESULTS').deleterow ;
     for j := 1 to Funct.Tables.Item('SINGLE_RESULTS').rowcount do Funct.Tables.Item('SINGLE_RESULTS').deleterow ;
     for j := 1 to Funct.Tables.Item('SAMPLE_RESULTS').rowcount do Funct.Tables.Item('SAMPLE_RESULTS').deleterow ;
  end else result := false;
end;


function TFSap.GetStTock(srz : string) : Integer ;
  var funct,tabb : variant ;
      j : integer ;
      op : string ;
begin
  Prijava(connection) ;
  if Connection.LogOn(0,true) = true then  (* parameter "true" = SilentLogOn *)
  begin
     SAPFunctions1.Connection := Idispatch(Connection);
     funct := sapFunctions1.add('BAPI_INSPPOINT_GETLIST');
  //   srz[1] := '8' ;
     funct.exports('INSPLOT').value := srz ;
     op := GetOperac(srz) ;
     funct.exports('INSPOPER').value := op ;

     if not funct.call then
     begin
       showMessage(Funct.exception) ;
       exit
     end ; ;
     tabb := funct.TABLES.item('INSPPOINT_LIST');
     result := tabb.rowcount ;
     for j := 1 to Funct.Tables.Item('INSPPOINT_LIST').rowcount do Funct.Tables.Item('INSPPOINT_LIST').deleterow ;
  end;
end;

procedure TFsap.Prijava(var connection : variant) ;
  //var prija : Tprijava ;
begin
  if prija.upo = '' then FPrijavaSAP.getPrijava(prija) ;
//  if prija.upo = '' then FPrijavaSAP.getNew(prija) ;
 // prija.upo := 'boncinar' ;
 // prija.ges := 'BonE4Q++spod' ;
//  prija.applic := 'sape4d.blanc-fischer.com' ;
  if trim(prija.upo) = 'rsg_rfc_1' then plant := '0401' else plant := '1061' ;
  Connection := SAPLogoncontrol1.newConnection;
  with prija do
  begin
    Connection.User              := trim(upo) ;
    Connection.System            := trim(sistem);
    Connection.Client            := trim(cli);
    Connection.ApplicationServer := 'sapr3.egoproducts.com';
    Connection.ApplicationServer := trim(applic);
    Connection.SystemNumber      := IntTostr(sisnum) ;
    Connection.Password          := trim(ges);
    Connection.Language          := trim(jezik) ;
  end ;


{  Connection                   := SAPLogoncontrol1.newConnection;
  Connection.User              := 'rsg_rfc_1' ;
  Connection.System            := 'P01';
  Connection.Client            := '101';
  Connection.ApplicationServer := 'sapr3.egoproducts.com';
  Connection.ApplicationServer := '10.0.2.41';
  Connection.SystemNumber      := '20';
  Connection.Password          := 'khg+987w';
  Connection.Language          := 'sl' ;     }

 {Connection                   := SAPLogoncontrol1.newConnection;
 // Connection.User              := 'boncinar' ;
  Connection.User              := 'AKDT_RFC' ;
 Connection.System            := 'E4Q';
 //  Connection.System            := 'Q01';
  Connection.Client            := '101';
 // Connection.ApplicationServer := '10.0.2.159';
 // Connection.ApplicationServer := '10.0.2.200';
   Connection.ApplicationServer := 'sape4d.blanc-fischer.com';
//  Connection.SystemNumber      := '00';
 Connection.SystemNumber      := '10';  }

 // Connection.Password          := 'oz7a}2cu9s2[';
 // Connection.Language          := 'sl'    }
end ;

{function TFsap.Getmat(mt,opr : string) : string ;
  var funct1 : variant ;
begin
  SAPFunctions1.Connection := Idispatch(Connection);
  funct1 := SAPFunctions1.add('ZRFC_CONV_MATNR_GET');
  funct1.exports('RFC_INPUT').value := mt ;
  funct1.exports('RFC_IO_KENNZ').value := opr ;
  Funct1.call ;
  result := funct1.imports('RFC_OUTPUT').value ;
end; }




end.
