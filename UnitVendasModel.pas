unit UnitVendasModel;

interface

type
  TDadosGerais = class
  private
    FCodCliente: Integer;
    FCliente: string;
    FQtdItem: Integer;
    FVlrNota: string;
//    FNumPedido: Integer;
//    FDataEmissao: string;
//    FCodCliente: Integer;
//    FValorTotal: Double;
  public
    property CodCliente: Integer read FCodCliente write FCodCliente;
    property Cliente: string read FCliente write FCliente;
    property QtdItem: Integer read FQtdItem write FQtdItem;
    property VlrNota: string read FVlrNota write FVlrNota;
//    property NumPedido: Integer read FNumPedido write FNumPedido;
//    property DataEmissao: string read FDataEmissao write FDataEmissao;
//    property CodCliente: Integer read FCodCliente write FCodCliente;
//    property ValorTotal: Double read FValorTotal write FValorTotal;
  end;

  TPedido = class
  private
    FID: Integer;
    FNumPedido: Integer;
    FCodProduto: Integer;
    FQuantidade: Integer;
    FValorUnitario: Double;
    FValorTotal: Double;
  public
    property ID: Integer read FID write FID;
    property NumPedido: Integer read FNumPedido write FNumPedido;
    property CodProduto: Integer read FCodProduto write FCodProduto;
    property Quantidade: Integer read FQuantidade write FQuantidade;
    property ValorUnitario: Double read FValorUnitario write FValorUnitario;
    property ValorTotal: Double read FValorTotal write FValorTotal;
  end;

  TCliente = class
  private
    FCodigo: Integer;
    FNome: string;
    FCidade: string;
    FUF: string;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Nome: string read FNome write FNome;
    property Cidade: string read FCidade write FCidade;
    property UF: string read FUF write FUF;
  end;

  TProduto = class
  private
    FCodigo: Integer;
    FDescricao: string;
    FPrecoVenda: Double;
    FQuandidade: Integer;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Descricao: string read FDescricao write FDescricao;
    property PrecoVenda: Double read FPrecoVenda write FPrecoVenda;
    property Quantidade: Integer read FQuandidade write FQuandidade;
  end;

implementation

end.
