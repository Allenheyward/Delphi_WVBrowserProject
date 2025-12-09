program WVBrowserProject;

uses
  Vcl.Forms,
  unit_Main in 'unit_Main.pas' {fm_Mian};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfm_Mian, fm_Mian);
  Application.Run;
end.
