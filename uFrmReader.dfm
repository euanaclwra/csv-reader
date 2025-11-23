object frmReader: TfrmReader
  Left = 0
  Top = 0
  Caption = 'CSV Reader'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lblTitulo: TLabel
    Left = 15
    Top = 20
    Width = 216
    Height = 28
    Caption = 'Leitor de Arquivos CSV'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btnAbrirArquivo: TButton
    Left = 15
    Top = 58
    Width = 106
    Height = 31
    Caption = 'Abrir Arquivo'
    TabOrder = 0
    OnClick = btnAbrirArquivoClick
  end
  object StringGrid1: TStringGrid
    AlignWithMargins = True
    Left = 0
    Top = 100
    Width = 624
    Height = 341
    Margins.Left = 0
    Margins.Top = 100
    Margins.Right = 0
    Margins.Bottom = 0
    Align = alClient
    TabOrder = 1
    ExplicitTop = 120
    ExplicitHeight = 321
  end
  object btnOrdenar1: TButton
    Left = 127
    Top = 58
    Width = 150
    Height = 31
    Caption = 'Ordenar por'
    TabOrder = 2
    Visible = False
    OnClick = btnOrdenar1Click
  end
  object btnOrdenar2: TButton
    Left = 283
    Top = 58
    Width = 150
    Height = 31
    Caption = 'Ordenar por'
    TabOrder = 3
    Visible = False
    OnClick = btnOrdenar2Click
  end
  object odCSV: TOpenDialog
    Filter = 'CSV Files|*.csv'
    Title = 'Selecione um Arquivo'
    Left = 544
    Top = 32
  end
end
