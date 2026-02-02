object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lblDigitePais: TLabel
    Left = 16
    Top = 19
    Width = 119
    Height = 15
    Caption = 'Digite o nome do pa'#237's:'
  end
  object lnlNomeOficial: TLabel
    Left = 18
    Top = 102
    Width = 76
    Height = 15
    Caption = 'Nome Oficial :'
  end
  object lblCapital: TLabel
    Left = 18
    Top = 131
    Width = 43
    Height = 15
    Caption = 'Capital :'
  end
  object lnlRegiao: TLabel
    Left = 18
    Top = 160
    Width = 42
    Height = 15
    Caption = 'Regi'#227'o :'
  end
  object lblPopulacao: TLabel
    Left = 18
    Top = 189
    Width = 62
    Height = 15
    Caption = 'Popula'#231#227'o :'
  end
  object lblNomeMoeda: TLabel
    Left = 18
    Top = 218
    Width = 95
    Height = 15
    Caption = 'Nome da moeda :'
  end
  object edtNomePais: TEdit
    Left = 16
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object btnConsultar: TButton
    Left = 160
    Top = 39
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 1
    OnClick = btnConsultarClick
  end
  object edtNomeOficial: TEdit
    Left = 160
    Top = 99
    Width = 217
    Height = 23
    TabOrder = 2
  end
  object edtCapital: TEdit
    Left = 160
    Top = 128
    Width = 217
    Height = 23
    TabOrder = 3
  end
  object edtRegiao: TEdit
    Left = 160
    Top = 157
    Width = 217
    Height = 23
    TabOrder = 4
  end
  object edtPopulacao: TEdit
    Left = 160
    Top = 186
    Width = 217
    Height = 23
    TabOrder = 5
  end
  object edtNomeMoeda: TEdit
    Left = 160
    Top = 215
    Width = 217
    Height = 23
    TabOrder = 6
  end
end
