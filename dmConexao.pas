unit dmConexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Phys.MySQLDef,
  FireDAC.ConsoleUI.Wait, FireDAC.Comp.UI, FireDAC.Phys.MySQL, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.IniFiles;

type
  TDM = class(TDataModule)
    conBanco: TFDConnection;
    qryConsulta: TFDQuery;
    PhysMySQLdrvrLnk: TFDPhysMySQLDriverLink;
    xWtCsr: TFDGUIxWaitCursor;
    qryPedidosProdutos: TFDQuery;
    tblPedidosProdutos: TFDTable;
    tblProdutosPedido: TFDMemTable;
    dsProdutosPedido: TDataSource;
    dsConsulta: TDataSource;
    qryDadosGerais: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    procedure ConfigurarConexao;
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDM }

procedure TDM.ConfigurarConexao;
var
  Ini: TIniFile;
begin
  Exit;

  Ini := TIniFile.Create(ExtractFilePath(ParamStr(0)) + 'config.ini');
  try
    conBanco.Connected := False;
    conBanco.Params.Clear;
    conBanco.DriverName := 'MySQL';

    conBanco.Params.Add('Database=' + Ini.ReadString('MySQL', 'Database', ''));
    conBanco.Params.Add('User_Name=' + Ini.ReadString('MySQL', 'User_Name', ''));
    conBanco.Params.Add('Password=' + Ini.ReadString('MySQL', 'Password', ''));
    conBanco.Params.Add('Server=' + Ini.ReadString('MySQL', 'Server', ''));
    conBanco.Params.Add('DriverID=' + Ini.ReadString('MySQL', 'DriverID', ''));

    conBanco.Params.Add('Port=' + Ini.ReadString('MySQL', 'Port', '3306'));
    conBanco.Params.Add('VendorLib=' + Ini.ReadString('MySQL', 'DriverDLL', ''));
    conBanco.Connected := True;
  finally
    Ini.Free;
  end;
end;

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  ConfigurarConexao;

end;

end.
