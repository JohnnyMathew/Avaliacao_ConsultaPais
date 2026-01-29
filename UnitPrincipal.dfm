object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  Caption = 'frmPrincipal'
  ClientHeight = 203
  ClientWidth = 460
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lblPais: TLabel
    Left = 16
    Top = 43
    Width = 24
    Height = 15
    Caption = 'Pa'#237's:'
  end
  object lblOficial: TLabel
    Left = 17
    Top = 88
    Width = 37
    Height = 15
    Caption = 'Oficial:'
  end
  object lblCapital: TLabel
    Left = 240
    Top = 88
    Width = 40
    Height = 15
    Caption = 'Capital:'
  end
  object lblRegiao: TLabel
    Left = 17
    Top = 120
    Width = 39
    Height = 15
    Caption = 'Regi'#227'o:'
  end
  object lblPopulacao: TLabel
    Left = 17
    Top = 157
    Width = 59
    Height = 15
    Caption = 'Popula'#231#227'o:'
  end
  object lblMoeda: TLabel
    Left = 240
    Top = 120
    Width = 40
    Height = 15
    Caption = 'Moeda:'
  end
  object edtPais: TEdit
    Left = 46
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object btnConsultar: TButton
    Left = 240
    Top = 39
    Width = 201
    Height = 25
    Caption = 'Consultar'
    TabOrder = 1
    OnClick = btnConsultarClick
  end
  object edtOficial: TEdit
    Left = 60
    Top = 85
    Width = 143
    Height = 23
    TabOrder = 2
  end
  object edtCapital: TEdit
    Left = 286
    Top = 85
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object edtRegiao: TEdit
    Left = 286
    Top = 117
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object edtPopulacao: TEdit
    Left = 62
    Top = 114
    Width = 141
    Height = 23
    TabOrder = 5
  end
  object edtMoeda: TEdit
    Left = 82
    Top = 154
    Width = 121
    Height = 23
    TabOrder = 6
  end
  object NetHTTPClient1: TNetHTTPClient
    UserAgent = 'Embarcadero URI Client/1.0'
    Left = 328
    Top = 144
  end
end
