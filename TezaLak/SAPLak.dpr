program SAPLak;

uses
  Vcl.Forms,
  zacetek in 'zacetek.pas' {Fzacetek},
  lak in 'lak.pas' {Flak},
  sap in 'sap.pas' {FSap},
  spirala in 'spirala.pas' {Fspirala},
  samoti in 'samoti.pas' {Fsamoti},
  PrijavaSAP in '..\..\PTC2\Generic\PrijavaSAP.pas' {FprijavaSAP},
  VpisPrijava in '..\..\PTC2\Generic\VpisPrijava.pas' {FVpisPrijava},
  deklar in '..\..\PTC2\Generic\deklar.pas',
  BazaSam in 'BazaSam.pas' {FBazaSam},
  konekt in 'konekt.pas' {Fkonekt},
  Platekode in 'Platekode.pas' {FPlatekode};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFzacetek, Fzacetek);
  Application.CreateForm(TFlak, Flak);
  Application.CreateForm(TFSap, FSap);
  Application.CreateForm(TFspirala, Fspirala);
  Application.CreateForm(TFsamoti, Fsamoti);
  Application.CreateForm(TFprijavaSAP, FprijavaSAP);
  Application.CreateForm(TFVpisPrijava, FVpisPrijava);
  Application.CreateForm(TFBazaSam, FBazaSam);
  Application.CreateForm(TFkonekt, Fkonekt);
  Application.CreateForm(TFPlatekode, FPlatekode);
  Application.Run;
end.
