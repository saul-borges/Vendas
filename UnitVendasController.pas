unit UnitVendasController;

interface

uses
//  FireDAC.Stan.Intf, FireDAC.Stan.Option,
//  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Data.DB, System.SysUtils, System.Variants,
  dmConexao, UnitVendasModel;

  type
//  TPedido = class
//  private
//    FID: Integer;
//    FNumPedido: Integer;
//    FCodProduto: Integer;
//    FQuantidade: Integer;
//    FValorUnitario: Double;
//    FValorTotal: Double;
//  public
//    property ID: Integer read FID write FID;
//    property NumPedido: Integer read FNumPedido write FNumPedido;
//    property CodProduto: Integer read FCodProduto write FCodProduto;
//    property Quantidade: Integer read FQuantidade write FQuantidade;
//    property ValorUnitario: Double read FValorUnitario write FValorUnitario;
//    property ValorTotal: Double read FValorTotal write FValorTotal;
//  end;

  TVendasController = class
  public
    function ListarPedidos: TFDQuery;
    function CarregaGridPedidos: TDataSource;
    function ConsultaCliente(var Cliente, Codigo: string): Boolean;
    function ApenasNumeros(Texto: string): Boolean;
    function Consulta(Colunas, Tabela, Filtro: string): TFDQuery;
    procedure PopulaGridCliente(Filtro: string);
    procedure PopulaGridProduto;
    function ProdutoDescricao(Codigo: string; var Valor: Double): string;
    function EncontraProduto(Codigo: string): TProduto;
    procedure ConfiguraMtProdutosPedidos;
    procedure InsereProdutoMemTable(AProduto: TProduto);
    procedure TotaisPedido(var Quantidade: Integer; var Valor: Double);
    procedure AlteraProdutoMemTable(AProduto: TProduto);
    procedure RemoveProdutoMemTable(Codigo: Integer);
    procedure ManipulaMemTable(AProduto: TProduto; Operacao: Integer);
    procedure GravarPedidos(CodCliente, TotalNota: string);
    function CarregarPedido(NumPedido: Integer): TDadosGerais;
    function DeletarPedido(Codigo: Integer): Boolean;
  end;

var
  dm: TDM;

implementation

{ TVendaController }

procedure TVendasController.InsereProdutoMemTable(AProduto: TProduto);
begin
  ManipulaMemTable(AProduto, 1);
end;

procedure TVendasController.AlteraProdutoMemTable(AProduto: TProduto);
begin
  ManipulaMemTable(AProduto, 2);
end;

function TVendasController.ApenasNumeros(Texto: string): Boolean;
var
  i: Integer;
begin
  Result := True;
  for i := 1 to Length(Texto) do
    if not(Texto[i] in ['0'..'9']) then
    begin
      Result := False;
      Break;
    end;
end;

function TVendasController.CarregaGridPedidos: TDataSource;
begin
  Result := dm.dsProdutosPedido;
end;

Function TVendasController.CarregarPedido(NumPedido: Integer): TDadosGerais;
var
  Qtd: Integer;
begin
  Qtd := 0;
  Result := TDadosGerais.Create;

  with dm.qryConsulta do
  begin
    Close;
    SQL.Clear;
    SQL.Add('Select pp.NumPedido, pp.CodProduto, p.Descricao, pp.ValorUnitario,');
    SQL.Add('  pp.Quantidade, pp.ValorTotal, dg.CodCliente, dg.ValorTotal TotalNota, c.Nome');
    SQL.Add('From dadosgerais dg');
    SQL.Add('Left Join pedidosprodutos pp on pp.NumPedido = dg.NumPedido');
    SQL.Add('Left Join produtos p on p.codigo = pp.CodProduto');
    SQL.Add('Join clientes c on c.Codigo = dg.CodCliente');
    SQL.Add('Where dg.NumPedido = :Num');
    ParamByName('Num').AsInteger := NumPedido;
    Open;
  end;

  dm.tblProdutosPedido.EmptyDataSet;

  while not dm.qryConsulta.Eof do
  begin
    dm.tblProdutosPedido.Append;

    dm.tblProdutosPedido.FieldByName('Codigo').AsInteger := dm.qryConsulta.FieldByName('CodProduto').AsInteger;
    dm.tblProdutosPedido.FieldByName('Descricao').AsString := dm.qryConsulta.FieldByName('Descricao').AsString;
    dm.tblProdutosPedido.FieldByName('PrecoVenda').AsFloat := dm.qryConsulta.FieldByName('ValorUnitario').AsFloat;
    dm.tblProdutosPedido.FieldByName('ValorUnitario').AsString := FormatFloat('R$ #,##0.00', dm.tblProdutosPedido.FieldByName('PrecoVenda').AsFloat);
    dm.tblProdutosPedido.FieldByName('Quantidade').AsInteger := dm.qryConsulta.FieldByName('Quantidade').AsInteger;
    dm.tblProdutosPedido.FieldByName('ValorItem').AsFloat := dm.qryConsulta.FieldByName('ValorTotal').AsFloat;
    dm.tblProdutosPedido.FieldByName('SubTotal').AsString := FormatFloat('R$ #,##0.00', dm.tblProdutosPedido.FieldByName('ValorItem').AsFloat);
    dm.tblProdutosPedido.Post;

    Qtd := Qtd + dm.tblProdutosPedido.FieldByName('Quantidade').AsInteger;

    dm.qryConsulta.Next;
  end;

  Result.CodCliente := dm.qryConsulta.FieldByName('CodCliente').AsInteger;
  Result.Cliente := dm.qryConsulta.FieldByName('Nome').AsString;
  Result.QtdItem := Qtd;
  Result.VlrNota := FormatFloat('R$ #,##0.00', dm.qryConsulta.FieldByName('TotalNota').AsFloat);
end;

function TVendasController.ConsultaCliente(var Cliente, Codigo: string): Boolean;
begin
  with dm.qryConsulta do
  begin
    Result := True;
    Close;
    SQL.Clear;
    SQL.Add('Select Codigo, Nome From Clientes Where');
    if ApenasNumeros(Trim(Cliente)) then
      SQL.Add('codigo = ' + Trim(Cliente))
    else
      SQL.Add('Nome like ' + QuotedStr('%' + Cliente + '%'));
    Open;
    if RecordCount < 2 then
    begin
      Cliente := FieldByName('Nome').AsString;
      Codigo := FieldByName('Codigo').AsString;
      Result := False;
    end;
  end;
end;

function TVendasController.DeletarPedido(Codigo: Integer): Boolean;
begin
  Result := True;
  try
    dm.conBanco.StartTransaction;

    with dm.qryConsulta do
    begin
      SQL.Text := 'Delete From pedidosprodutos Where NumPedido = :Codigo';
      ParamByName('Codigo').AsInteger := Codigo;
      ExecSQL;

      SQL.Text := 'Delete From dadosgerais Where NumPedido = :Codigo';
      ParamByName('Codigo').AsInteger := Codigo;
      ExecSQL;
    end;

    dm.conBanco.Commit;
  except on E: Exception do
  begin
    dm.conBanco.Rollback;
    Result := False;
  end;
  end;
end;

function TVendasController.EncontraProduto(Codigo: string): TProduto;
begin
  dm.qryConsulta := Consulta('*', 'Produtos', 'Codigo = ' + Codigo);

  if not dm.qryConsulta.IsEmpty then
  begin
    Result := TProduto.Create;
    Result.Codigo := dm.qryConsulta.FieldByName('Codigo').AsInteger;
    Result.Descricao := dm.qryConsulta.FieldByName('Descricao').AsString;
    Result.PrecoVenda := dm.qryConsulta.FieldByName('PrecoVenda').AsFloat;
  end
  else
    Result := nil;
end;

procedure TVendasController.GravarPedidos(CodCliente, TotalNota: string);
var
  Pedidos: TPedido;
  ValorTotal: Double;
  DataNota: TDateTime;
  NumeroPedido: Integer;
begin
  Pedidos := TPedido.Create;

  with dm.qryDadosGerais do
  begin
    ValorTotal := StrToFloatDef(StringReplace(TotalNota, '.', '', [rfReplaceAll]), 0);
    DataNota := Now;
    Close;

    SQL.Clear;

    SQL.Text := 'Insert Into dadosgerais(DataEmissao, CodCliente, ValorTotal) Values(:Dt, :CodCliente, :ValorTotal)';
    ParamByName('Dt').AsDateTime := DataNota;
    ParamByName('CodCliente').AsInteger := StrToInt(CodCliente);
    ParamByName('ValorTotal').AsFloat := ValorTotal;

    ExecSQL;

    Close;
    SQL.Clear;
    SQL.Text := 'Select NumPedido From dadosgerais Where CodCliente = :Cod and ValorTotal = :Valor';
    ParamByName('Cod').AsInteger := StrToInt(CodCliente);
    ParamByName('Valor').AsFloat := ValorTotal;
    Open;

    NumeroPedido := FieldByName('NumPedido').AsInteger;
  end;

  dm.tblProdutosPedido.First;
  with dm.tblPedidosProdutos do
  begin
    while not dm.tblProdutosPedido.Eof do
    begin
      Close;
      SQL.Clear;

      SQL.Add('Insert Into pedidosprodutos(NumPedido, CodProduto, Quantidade, ValorUnitario, ValorTotal) Values(:NumPedido, :Cod, :Qtd, :VlrVenda, :VlrItem)');
      ParamByName('NumPedido').AsInteger := NumeroPedido;
      ParamByName('Cod').AsInteger := dm.tblProdutosPedido.FieldByName('Codigo').AsInteger;
      ParamByName('Qtd').AsInteger := dm.tblProdutosPedido.FieldByName('Quantidade').AsInteger;
      ParamByName('VlrVenda').AsFloat := dm.tblProdutosPedido.FieldByName('PrecoVenda').AsFloat;
      ParamByName('VlrItem').AsFloat := dm.tblProdutosPedido.FieldByName('ValorItem').AsFloat;
      ExecSQL;

      dm.tblProdutosPedido.Next;
    end;
  end;
end;

function TVendasController.ListarPedidos: TFDQuery;
begin
  Result := dm.qryConsulta;
  Result.SQL.Text := 'Select * From pedidosprodutos';
  Result.Open;
end;

procedure TVendasController.ManipulaMemTable(AProduto: TProduto; Operacao: Integer);
begin
///  Operações
///  1 - Insere
///  2 - Altera
///  3 - Remove

  with dm.tblProdutosPedido do
  begin
    case Operacao of
      1: Append;
      2: begin
        if not(State in [dsEdit, dsInsert]) then
          Edit;
        end;
      3: begin
        Delete;
        Exit;
      end;
    end;

    FieldByName('Codigo').AsInteger := AProduto.Codigo;
    FieldByName('Descricao').AsString := AProduto.Descricao;
    FieldByName('PrecoVenda').AsFloat := AProduto.PrecoVenda;
    FieldByName('ValorUnitario').AsString := FormatFloat('R$ #,##0.00', AProduto.PrecoVenda);
    FieldByName('Quantidade').AsInteger := AProduto.Quantidade;
    FieldByName('ValorItem').AsFloat := AProduto.PrecoVenda * AProduto.Quantidade;
    FieldByName('SubTotal').AsString := FormatFloat('R$ #,##0.00', FieldByName('ValorItem').AsFloat);
    Post;
  end;

end;

procedure TVendasController.ConfiguraMtProdutosPedidos;
begin
  with dm.tblProdutosPedido do
  begin
    Close;
    FieldDefs.Clear;
    FieldDefs.Add('Codigo', ftInteger);
    FieldDefs.Add('Descricao', ftString, 30);
    FieldDefs.Add('PrecoVenda', ftFloat);
    FieldDefs.Add('ValorUnitario', ftString, 8, False);
    FieldDefs.Add('Quantidade', ftInteger);
    FieldDefs.Add('ValorItem', ftFloat);
    FieldDefs.Add('SubTotal', ftString, 10, False);

    CreateDataSet;
  end;
end;

function TVendasController.Consulta(Colunas, Tabela, Filtro: string): TFDQuery;
begin
  Result := dm.qryConsulta;
  Result.Close;
  Result.SQL.Text := Concat('Select ', Colunas, ' From ', Tabela, ' Where ', Filtro);
  Result.Open;
end;

procedure TVendasController.PopulaGridCliente(Filtro: string);
var
  Parametro: string;
begin
  if ApenasNumeros(Trim(Filtro)) then
    Parametro := 'Codigo = ' + Trim(Filtro)
  else
    Parametro := 'Nome like ' + QuotedStr('%' + Filtro + '%');
end;

procedure TVendasController.PopulaGridProduto;
begin
  with dm.qryConsulta do
  begin
    Close;
    SQL.Clear;
    SQL.Add('Select * From Produtos');
    Open;
  end;
end;

function TVendasController.ProdutoDescricao(Codigo: string; var Valor: Double): string;
begin
  Result := NullAsStringValue;
  with dm.qryConsulta do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'Select * From produtos Where codigo = ' + Trim(Codigo);
    Open;

    Result := FieldByName('Descricao').AsString;
  end;
end;

procedure TVendasController.RemoveProdutoMemTable(Codigo: Integer);
var
  Produto: TProduto;
begin
  ManipulaMemTable(Produto, 3);
end;

procedure TVendasController.TotaisPedido(var Quantidade: Integer; var Valor: Double);
begin
  Quantidade := 0;
  Valor := 0;

  dm.tblProdutosPedido.First;
  while not dm.tblProdutosPedido.Eof do
  begin
    Quantidade := Quantidade + dm.tblProdutosPedido.FieldByName('Quantidade').AsInteger;
    Valor := Valor + dm.tblProdutosPedido.FieldByName('ValorItem').AsFloat;
    dm.tblProdutosPedido.Next;
  end;
end;

end.
