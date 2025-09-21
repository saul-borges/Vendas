object FrmVendas: TFrmVendas
  Left = 0
  Top = 0
  Caption = 'FrmVendas'
  ClientHeight = 441
  ClientWidth = 473
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlCliente: TPanel
    Left = 0
    Top = 0
    Width = 473
    Height = 97
    Align = alTop
    TabOrder = 0
    object edtCliente: TLabeledEdit
      Left = 16
      Top = 32
      Width = 441
      Height = 23
      EditLabel.Width = 134
      EditLabel.Height = 15
      EditLabel.Caption = 'C'#243'digo/Nome do Cliente'
      TabOrder = 0
      Text = ''
      OnExit = edtClienteExit
      OnKeyDown = edtClienteKeyDown
    end
    object btnIncluir: TButton
      Left = 16
      Top = 61
      Width = 75
      Height = 25
      Caption = 'Incluir'
      TabOrder = 1
      Visible = False
      OnClick = btnIncluirClick
    end
    object btnGravar: TButton
      Left = 104
      Top = 61
      Width = 105
      Height = 25
      Caption = 'Gravar Pedido'
      TabOrder = 2
      OnClick = btnGravarClick
    end
    object edtClienteCodigo: TEdit
      Left = 416
      Top = 61
      Width = 41
      Height = 23
      TabOrder = 3
      Text = 'edtClienteCodigo'
      Visible = False
    end
    object btnCancelar: TButton
      Left = 224
      Top = 61
      Width = 105
      Height = 25
      Caption = 'Cancelar Pedido'
      TabOrder = 4
      OnClick = btnCancelarClick
    end
  end
  object pnlInfo: TPanel
    Left = 0
    Top = 405
    Width = 473
    Height = 36
    Align = alBottom
    TabOrder = 1
    object edtTotalNota: TLabeledEdit
      Left = 370
      Top = 6
      Width = 89
      Height = 23
      EditLabel.Width = 54
      EditLabel.Height = 23
      EditLabel.Caption = 'Total Nota'
      LabelPosition = lpLeft
      TabOrder = 0
      Text = ''
    end
    object edtTotalItens: TLabeledEdit
      Left = 242
      Top = 6
      Width = 39
      Height = 23
      EditLabel.Width = 53
      EditLabel.Height = 23
      EditLabel.Caption = 'Total Itens'
      LabelPosition = lpLeft
      TabOrder = 1
      Text = ''
    end
  end
  object pnlPedidos: TPanel
    Left = 0
    Top = 97
    Width = 473
    Height = 308
    Align = alClient
    TabOrder = 2
    object grdPedido: TDBGrid
      Left = 1
      Top = 1
      Width = 471
      Height = 306
      Align = alClient
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnKeyDown = grdPedidoKeyDown
    end
  end
  object pnlConsulta: TPanel
    Left = 32
    Top = 97
    Width = 397
    Height = 249
    TabOrder = 4
    Visible = False
    object lblConsultaTitulo: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 389
      Height = 15
      Align = alTop
      Alignment = taCenter
      Caption = 'Titulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 32
    end
    object lblConsultaInfoSelecao: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 217
      Width = 389
      Height = 30
      Margins.Top = 2
      Margins.Bottom = 1
      Align = alBottom
      Caption = 
        'Selecione item e pressione ENTER ou Clique Duplo '#13#10'Para cancelar' +
        ', pressione ESC'
      WordWrap = True
      ExplicitWidth = 268
    end
    object grdConsulta: TDBGrid
      Left = 1
      Top = 22
      Width = 395
      Height = 193
      Align = alClient
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnDblClick = grdConsultaDblClick
      OnKeyDown = grdConsultaKeyDown
    end
  end
  object pnlProduto: TPanel
    Left = 112
    Top = 161
    Width = 345
    Height = 121
    TabOrder = 3
    Visible = False
    object lblProdutoTitulo: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 337
      Height = 15
      Align = alTop
      Alignment = taCenter
      Caption = 'Pedidos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 43
    end
    object edtProdutoCod: TLabeledEdit
      Left = 42
      Top = 25
      Width = 39
      Height = 23
      EditLabel.Width = 22
      EditLabel.Height = 23
      EditLabel.Caption = 'Cod'
      LabelPosition = lpLeft
      TabOrder = 0
      Text = ''
      OnDblClick = edtProdutoCodDblClick
      OnExit = edtProdutoCodExit
      OnKeyDown = edtProdutoCodKeyDown
    end
    object edtProdutoDescricao: TEdit
      Left = 87
      Top = 25
      Width = 242
      Height = 23
      ReadOnly = True
      TabOrder = 1
    end
    object edtProdutoQtd: TLabeledEdit
      Left = 42
      Top = 54
      Width = 39
      Height = 23
      EditLabel.Width = 26
      EditLabel.Height = 23
      EditLabel.Caption = 'Qtde'
      LabelPosition = lpLeft
      NumbersOnly = True
      TabOrder = 2
      Text = ''
      OnExit = edtProdutoQtdExit
      OnKeyDown = edtProdutoQtdKeyDown
    end
    object edtProdutoValor: TLabeledEdit
      Left = 130
      Top = 54
      Width = 77
      Height = 23
      EditLabel.Width = 26
      EditLabel.Height = 23
      EditLabel.Caption = 'Valor'
      LabelPosition = lpLeft
      NumbersOnly = True
      TabOrder = 3
      Text = ''
      OnExit = edtProdutoQtdExit
      OnKeyDown = edtProdutoQtdKeyDown
    end
    object btnProdutoIncluir: TButton
      Left = 42
      Top = 88
      Width = 75
      Height = 25
      Caption = 'Incluir'
      TabOrder = 5
      OnClick = btnProdutoIncluirClick
    end
    object btnProdutoCancelar: TButton
      Left = 130
      Top = 88
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 6
      OnClick = btnProdutoCancelarClick
    end
    object btnProdutoFechar: TButton
      Left = 217
      Top = 88
      Width = 75
      Height = 25
      Caption = 'Fechar'
      TabOrder = 7
      OnClick = btnProdutoFecharClick
    end
    object edtProdutoTotal: TLabeledEdit
      Left = 252
      Top = 54
      Width = 77
      Height = 23
      EditLabel.Width = 25
      EditLabel.Height = 23
      EditLabel.Caption = 'Total'
      LabelPosition = lpLeft
      NumbersOnly = True
      TabOrder = 4
      Text = ''
      OnKeyDown = edtProdutoQtdKeyDown
    end
  end
end
