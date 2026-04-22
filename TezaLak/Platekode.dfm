object FPlatekode: TFPlatekode
  Left = 0
  Top = 0
  Caption = 'FPlatekode'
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
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 16
    ExplicitWidth = 185
    object Button1: TButton
      Left = 152
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 272
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Dolga koda'
      TabOrder = 1
      OnClick = Button2Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 852
    Height = 371
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 112
    ExplicitTop = 104
    ExplicitWidth = 185
    ExplicitHeight = 41
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 850
      Height = 369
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
    Left = 160
    Top = 105
  end
  object ADOQuery1: TADOQuery
    Connection = Fkonekt.ADOConnection1
    Parameters = <>
    Left = 256
    Top = 105
  end
end
