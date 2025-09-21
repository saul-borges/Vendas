unit UnitVendasView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids,
  UnitVendasController, UnitVendasModel, System.StrUtils;

type
  TFrmVendas = class(TForm)
    pnlCliente: TPanel;
    edtCliente: TLabeledEdit;
    btnIncluir: TButton;
    btnGravar: TButton;
    pnlInfo: TPanel;
    edtTotalNota: TLabeledEdit;
    edtTotalItens: TLabeledEdit;
    pnlPedidos: TPanel;
    grdPedido: TDBGrid;
    pnlProduto: TPanel;
    lblProdutoTitulo: TLabel;
    edtProdutoCod: TLabeledEdit;
    edtProdutoDescricao: TEdit;
    edtProdutoQtd: TLabeledEdit;
    edtProdutoValor: TLabeledEdit;
    btnProdutoIncluir: TButton;
    btnProdutoCancelar: TButton;
    btnProdutoFechar: TButton;
    edtClienteCodigo: TEdit;
    pnlConsulta: TPanel;
    lblConsultaTitulo: TLabel;
    lblConsultaInfoSelecao: TLabel;
    grdConsulta: TDBGrid;
    edtProdutoTotal: TLabeledEdit;
    btnCancelar: TButton;
    procedure edtClienteExit(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnProdutoFecharClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnProdutoIncluirClick(Sender: TObject);
    procedure grdConsultaDblClick(Sender: TObject);
    procedure grdConsultaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtProdutoCodDblClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtProdutoCodExit(Sender: TObject);
    procedure edtProdutoCodKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtProdutoQtdExit(Sender: TObject);
    procedure edtProdutoQtdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnProdutoCancelarClick(Sender: TObject);
    procedure grdPedidoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    procedure PesquisaProduto;
    procedure LimparCamposProduto;
//    procedure CarregaProduto(Produto: TProduto);
    procedure AtualizaTotais;
    procedure ControlePedidos;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmVendas: TFrmVendas;
  FController: TVendasController;

implementation

{$R *.dfm}

procedure TFrmVendas.AtualizaTotais;
var
  Quantidade: Integer;
  Valor: Double;
begin
  FController.TotaisPedido(Quantidade, Valor);
  edtTotalItens.Text := IntToStr(Quantidade);
  edtTotalNota.Text := FormatFloat('R$ #,##0.00', Valor);
end;

procedure TFrmVendas.btnCancelarClick(Sender: TObject);
var
  NumPedidoStr: string;
  NumPedido: Integer;
  Sucesso: Boolean;
begin
  NumPedidoStr := InputBox('Carregar Pedido', 'Informe o número do pedido:', '');
  if TryStrToInt(NumPedidoStr, NumPedido) then
  begin
    Sucesso := FController.DeletarPedido(NumPedido);

    ShowMessage(IfThen(Sucesso, 'Pedido excluido com sucesso!', 'Erro ao excluir'));
  end;
end;

procedure TFrmVendas.btnGravarClick(Sender: TObject);
var
  NumPedidoStr: string;
  NumPedido: Integer;
  Pedido: TDadosGerais;
begin
  if btnGravar.Caption = 'Gravar Pedidos' then
  begin
    FController.GravarPedidos(edtClienteCodigo.Text, Copy(edtTotalNota.Text, 4, Length(edtTotalNota.Text) -3));

    FController.ConfiguraMtProdutosPedidos;
    edtCliente.Text := NullAsStringValue;
    edtTotalItens.Text := NullAsStringValue;
    edtTotalNota.Text := NullAsStringValue;
    edtCliente.SetFocus;

    ShowMessage('Dados gravados com sucesso!');
  end
  else if btnGravar.Caption = 'Carregar Pedidos' then
  begin
//    Pedido := TDadosGerais.Create;
    FController.ConfiguraMtProdutosPedidos;

    if grdPedido.DataSource = nil then
      grdPedido.DataSource := dm.dsProdutosPedido;

    NumPedidoStr := InputBox('Carregar Pedido', 'Informe o número do pedido:', '');
    if TryStrToInt(NumPedidoStr, NumPedido) then
    begin
      Pedido := FController.CarregarPedido(NumPedido);
      edtCliente.Text := Pedido.Cliente;
      edtClienteCodigo.Text := IntToStr(Pedido.CodCliente);
      edtTotalItens.Text := IntToStr(Pedido.QtdItem);
      edtTotalNota.Text := Pedido.VlrNota;

      ControlePedidos;
    end
    else
      ShowMessage('Número inválido!');

    FreeAndNil(Pedido);
  end;
end;

procedure TFrmVendas.btnIncluirClick(Sender: TObject);
begin
  FController.ConfiguraMtProdutosPedidos;

  pnlProduto.Visible := True;
  edtProdutoCod.SetFocus;
  edtTotalNota.Text := NullAsStringValue;
  edtTotalItens.Text := NullAsStringValue;
end;

procedure TFrmVendas.btnProdutoCancelarClick(Sender: TObject);
begin
  LimparCamposProduto;
end;

procedure TFrmVendas.btnProdutoFecharClick(Sender: TObject);
begin
  pnlProduto.Visible := False;
end;

procedure TFrmVendas.btnProdutoIncluirClick(Sender: TObject);
var
  Produto: TProduto;
begin
  if grdPedido.DataSource = nil then
    grdPedido.DataSource := dm.dsProdutosPedido;
  grdPedido.Columns[2].Visible := False;
  grdPedido.Columns[5].Visible := False;

  Produto := TProduto.Create;
  try
    Produto.Codigo := StrToIntDef(edtProdutoCod.Text, 0);
    Produto.Descricao := edtProdutoDescricao.Text;
    Produto.PrecoVenda := StrToFloatDef(edtProdutoValor.Text, 0);
    Produto.Quantidade := StrToIntDef(edtProdutoQtd.Text, 1);

    if btnProdutoIncluir.Caption = 'Incluir' then
      FController.InsereProdutoMemTable(Produto)
    else if btnProdutoIncluir.Caption = 'Alterar' then
      FController.AlteraProdutoMemTable(Produto);

  finally
    FreeAndNil(Produto);
  end;

  AtualizaTotais;

  LimparCamposProduto;

  if btnProdutoIncluir.Caption = 'Alterar' then
  begin
    pnlProduto.Visible := False;
    btnProdutoIncluir.Caption := 'Incluir';
    edtProdutoCod.ReadOnly := False;
  end;
end;

procedure TFrmVendas.ControlePedidos;
begin
  btnIncluir.Visible := not(edtCliente.Text = '');
  btnGravar.Caption := IfThen(edtCliente.Text = '', 'Carregar', 'Gravar') + ' Pedidos';
  btnCancelar.Visible := edtCliente.Text = '';
end;

//procedure TFrmVendas.CarregaProduto(Produto: TProduto);
//begin
//  edtProdutoCod.Text := IntToStr(Produto.Codigo);
//  edtProdutoDescricao.Text := Produto.Descricao;
//  edtProdutoQtd.Text := IntToStr(Produto.Quantidade);
//  edtProdutoValor.Text := FloatToStr(Produto.PrecoVenda);
//  edtProdutoTotal.Text := grdPedido.DataSource.DataSet.FieldByName('').AsString;
//end;

procedure TFrmVendas.edtClienteExit(Sender: TObject);
var
  NomeCliente, CodCliente: string;
  MultiploRetorno: Boolean;
begin
  if not(edtCliente.Text = '') then
  begin
    NomeCliente := edtCliente.Text;
    MultiploRetorno := FController.ConsultaCliente(NomeCliente, CodCliente);
    pnlConsulta.Visible := MultiploRetorno;
    if MultiploRetorno then
    begin
      grdConsulta.DataSource := dm.dsConsulta;
      FController.PopulaGridCliente(edtCliente.Text);
      lblConsultaTitulo.Caption := 'Lista de Clientes';
      grdConsulta.SetFocus;
    end
    else
    begin
      edtClienteCodigo.Text := CodCliente;
      edtCliente.Text := NomeCliente;
    end;
  end;

  ControlePedidos;
end;

procedure TFrmVendas.edtClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
    begin
      if Trim(edtCliente.Text) <> '' then
        btnIncluirClick(Sender);
    end;
  end;
end;

procedure TFrmVendas.edtProdutoCodDblClick(Sender: TObject);
begin
  if edtProdutoCod.Text = '' then
  begin
    grdConsulta.DataSource := dm.dsConsulta;
    pnlConsulta.Visible := True;
    pnlConsulta.BringToFront;
    FController.PopulaGridProduto;
    lblConsultaTitulo.Caption := 'Lista de Produtos';
    grdConsulta.SetFocus;
  end;
end;

procedure TFrmVendas.edtProdutoCodExit(Sender: TObject);
begin
  if edtProdutoCod.Text = NullAsStringValue then
    Exit;

  PesquisaProduto;
end;

procedure TFrmVendas.edtProdutoCodKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
    begin
      if Trim(edtProdutoCod.Text) <> '' then
        PesquisaProduto;
    end;
  end;
end;

procedure TFrmVendas.edtProdutoQtdExit(Sender: TObject);
begin
  if Trim(edtProdutoQtd.Text) = NullAsStringValue then
    Exit;

  edtProdutoTotal.Text := FormatFloat('0.00', StrToFloat(edtProdutoQtd.Text) * StrToFloat(edtProdutoValor.Text));
end;

procedure TFrmVendas.edtProdutoQtdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    Perform(WM_NEXTDLGCTL, 0, 0);
  end;
end;

procedure TFrmVendas.FormCreate(Sender: TObject);
begin
  FController := TVendasController.Create;
  FrmVendas.Caption := 'Sistema de Vendas';
  btnGravar.Caption := 'Carregar Pedido';
end;

procedure TFrmVendas.grdConsultaDblClick(Sender: TObject);
begin
  if lblConsultaTitulo.Caption = 'Lista de Clientes' then
  begin
    edtClienteCodigo.Text := grdConsulta.DataSource.DataSet.FieldByName('Codigo').AsString;
    edtCliente.Text := grdConsulta.DataSource.DataSet.FieldByName('Nome').AsString;
  end
  else if lblConsultaTitulo.Caption = 'Lista de Produtos' then
  begin
    edtProdutoCod.Text := grdConsulta.DataSource.DataSet.FieldByName('Codigo').AsString;
    edtProdutoDescricao.Text := grdConsulta.DataSource.DataSet.FieldByName('Descricao').AsString;
    edtProdutoValor.Text := grdConsulta.DataSource.DataSet.FieldByName('PrecoVenda').AsString;
    edtProdutoQtd.SetFocus;
  end;

  pnlConsulta.Visible := False;
end;

procedure TFrmVendas.grdConsultaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if lblConsultaTitulo.Caption = 'Lista de Clientes' then
  begin
    case Key of
      VK_RETURN: //Enter
      begin
        pnlConsulta.Visible := False;
        edtClienteCodigo.Text := grdConsulta.DataSource.DataSet.FieldByName('Codigo').AsString;
        edtCliente.Text := grdConsulta.DataSource.DataSet.FieldByName('Nome').AsString;
      end;

      VK_ESCAPE: //ESC
      begin
        pnlConsulta.Visible := False;
        edtCliente.Text := NullAsStringValue;
      end;
    end;
  end
  else if lblConsultaTitulo.Caption = 'Lista de Produtos' then
  begin
    case Key of
      VK_RETURN: //Enter
      begin
        pnlConsulta.Visible := False;
        edtProdutoCod.Text := grdConsulta.DataSource.DataSet.FieldByName('Codigo').AsString;
        edtProdutoDescricao.Text := grdConsulta.DataSource.DataSet.FieldByName('Descricao').AsString;
        edtProdutoValor.Text := grdConsulta.DataSource.DataSet.FieldByName('PrecoVenda').AsString;
      end;

      VK_ESCAPE: //ESC
      begin
        pnlConsulta.Visible := False;
        edtProdutoCod.Text := NullAsStringValue;
        edtProdutoDescricao.Text := NullAsStringValue;
        edtProdutoValor.Text := NullAsStringValue;
      end;
    end;
  end;
end;

procedure TFrmVendas.grdPedidoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN: //Enter
    begin
      pnlProduto.Visible := True;
      btnProdutoIncluir.Caption := 'Alterar';

      edtProdutoCod.Text := grdPedido.DataSource.DataSet.FieldByName('Codigo').AsString;
      edtProdutoDescricao.Text := grdPedido.DataSource.DataSet.FieldByName('Descricao').AsString;
      edtProdutoQtd.Text := grdPedido.DataSource.DataSet.FieldByName('Quantidade').AsString;
      edtProdutoValor.Text := grdPedido.DataSource.DataSet.FieldByName('PrecoVenda').AsString;
      edtProdutoTotal.Text := grdPedido.DataSource.DataSet.FieldByName('ValorItem').AsString;

      edtProdutoCod.ReadOnly := True;
    end;

    VK_DELETE: //Del
    begin
      if MessageDlg('Deseja realmente excluir este item?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        FController.RemoveProdutoMemTable(grdPedido.DataSource.DataSet.FieldByName('Codigo').AsInteger);
      AtualizaTotais;
    end;
  end;
end;

procedure TFrmVendas.LimparCamposProduto;
begin
  edtProdutoCod.Text := NullAsStringValue;
  edtProdutoDescricao.Text := NullAsStringValue;
  edtProdutoQtd.Text := NullAsStringValue;
  edtProdutoValor.Text := NullAsStringValue;
  edtProdutoTotal.Text := NullAsStringValue;

  edtProdutoCod.SetFocus;
end;

procedure TFrmVendas.PesquisaProduto;
var
  Produto: TProduto;
begin
  Produto := FController.EncontraProduto(edtProdutoCod.Text);
  if Assigned(Produto) then
  begin
    edtProdutoDescricao.Text := Produto.Descricao;
    edtProdutoValor.Text := FloatToStr(Produto.PrecoVenda);
    edtProdutoQtd.SetFocus;
    FreeAndNil(Produto);
  end
  else
    ShowMessage('Código inexistente!');
end;

end.
