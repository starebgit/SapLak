object Fzacetek: TFzacetek
  Left = 0
  Top = 0
  Caption = 'Prepis v SAP'
  ClientHeight = 456
  ClientWidth = 872
  Color = clActiveCaption
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 19
  object Button1: TButton
    Left = 136
    Top = 335
    Width = 89
    Height = 41
    Caption = 'Prepis'
    Enabled = False
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    Visible = False
  end
  object Button2: TButton
    Left = 280
    Top = 342
    Width = 75
    Height = 25
    Caption = 'Button2'
    Enabled = False
    TabOrder = 1
    Visible = False
  end
  object Button3: TButton
    Left = 384
    Top = 48
    Width = 105
    Height = 41
    Caption = 'Te'#382'a laka'
    TabOrder = 2
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 360
    Top = 128
    Width = 153
    Height = 41
    Caption = 'Upornost '#353'piral '
    TabOrder = 3
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 384
    Top = 304
    Width = 105
    Height = 41
    Caption = 'Konec'
    TabOrder = 4
    OnClick = Button5Click
  end
  object Button6: TButton
    Left = 360
    Top = 208
    Width = 153
    Height = 41
    Caption = 'Upornost '#353'amotov'
    TabOrder = 5
    OnClick = Button6Click
  end
  object Button7: TButton
    Left = 632
    Top = 48
    Width = 121
    Height = 41
    Caption = 'Baza '#353'amotov'
    TabOrder = 6
    OnClick = Button7Click
  end
  object Button8: TButton
    Left = 672
    Top = 160
    Width = 97
    Height = 33
    Caption = 'Kode plat'
    TabOrder = 7
    OnClick = Button8Click
  end
end
