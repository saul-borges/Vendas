program Vendas;

uses
  Vcl.Forms,
  UnitVendasView in 'UnitVendasView.pas' {FrmVendas},
  dmConexao in 'dmConexao.pas' {DM: TDataModule},
  UnitVendaController in 'UnitVendasController.pas',
  UnitVendasModel in 'UnitVendasModel.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFrmVendas, FrmVendas);
  Application.Run;
end.
