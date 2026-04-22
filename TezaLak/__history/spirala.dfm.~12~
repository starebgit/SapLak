object Fspirala: TFspirala
  Left = 0
  Top = 0
  Caption = 'Fspirala'
  ClientHeight = 412
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 852
    Height = 49
    Align = alTop
    TabOrder = 0
    object Button1: TButton
      Left = 184
      Top = 13
      Width = 75
      Height = 25
      Caption = 'Prepis'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button2'
      TabOrder = 1
      Visible = False
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 416
      Top = 18
      Width = 105
      Height = 25
      Caption = #352'tev. insp. to'#269'k'
      TabOrder = 2
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 576
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button4'
      TabOrder = 3
      Visible = False
      OnClick = Button4Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 49
    Width = 852
    Height = 363
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 850
      Height = 361
      Align = alClient
      DataSource = DataSource1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 336
    Top = 121
  end
  object ADOQuery1: TADOQuery
    Connection = Fkonekt.ADOConnection1
    Parameters = <>
    Left = 480
    Top = 121
  end
end
