object Fsamoti: TFsamoti
  Left = 0
  Top = 0
  Caption = 'Fsamoti'
  ClientHeight = 695
  ClientWidth = 1060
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
    Width = 1060
    Height = 57
    Align = alTop
    BevelOuter = bvLowered
    TabOrder = 0
    object Button1: TButton
      Left = 184
      Top = 14
      Width = 75
      Height = 25
      Caption = 'Prepis v SAP'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Edit1: TEdit
      Left = 376
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object Button2: TButton
      Left = 560
      Top = 16
      Width = 105
      Height = 25
      Caption = #352'tev. insp. to'#269'k'
      TabOrder = 2
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 728
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Button3'
      TabOrder = 3
      Visible = False
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 864
      Top = 14
      Width = 75
      Height = 25
      Caption = 'Analiza'
      TabOrder = 4
      OnClick = Button4Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 57
    Width = 1060
    Height = 638
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1058
      Height = 636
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
    Left = 568
    Top = 201
  end
  object ADOQuery1: TADOQuery
    Connection = Fkonekt.ADOConnection1
    Parameters = <>
    Left = 664
    Top = 201
  end
end
