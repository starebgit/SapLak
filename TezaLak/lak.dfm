object Flak: TFlak
  Left = 0
  Top = 0
  Caption = 'Flak'
  ClientHeight = 478
  ClientWidth = 866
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
    Width = 866
    Height = 65
    Align = alTop
    TabOrder = 0
    object Button1: TButton
      Left = 160
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Prepis'
      TabOrder = 0
      OnClick = Button1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 866
    Height = 413
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 864
      Height = 411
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
    Left = 120
    Top = 153
  end
  object ADOQuery1: TADOQuery
    Connection = Fkonekt.ADOConnection1
    Parameters = <>
    Left = 232
    Top = 153
  end
end
