object GeneratePassword: TGeneratePassword
  Left = 0
  Top = 0
  Caption = 'GeneratePassword'
  ClientHeight = 225
  ClientWidth = 415
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object edtLength: TEdit
    Left = 8
    Top = 25
    Width = 65
    Height = 23
    TabOrder = 0
    Text = 'L'#228'nge'
  end
  object chkUpper: TCheckBox
    Left = 8
    Top = 80
    Width = 121
    Height = 17
    Caption = 'Gro'#223'buchstaben'
    TabOrder = 1
  end
  object chkLower: TCheckBox
    Left = 8
    Top = 103
    Width = 121
    Height = 17
    Caption = 'Kleinbuchstae'#180'ben'
    TabOrder = 2
  end
  object chkDigits: TCheckBox
    Left = 176
    Top = 103
    Width = 121
    Height = 17
    Caption = 'Ziffern'
    TabOrder = 3
  end
  object chkSpecial: TCheckBox
    Left = 176
    Top = 80
    Width = 121
    Height = 17
    Caption = 'Sonderzeichen'
    TabOrder = 4
  end
  object edtPassword: TEdit
    Left = 87
    Top = 25
    Width = 210
    Height = 23
    TabOrder = 5
    Text = 'Ergebnis'
  end
  object btnGenerate: TButton
    Left = 144
    Top = 160
    Width = 75
    Height = 25
    Caption = 'Generate'
    TabOrder = 6
    OnClick = btnGenerateClick
  end
  object btnCopy: TButton
    Left = 312
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Copy'
    TabOrder = 7
    OnClick = btnCopyClick
  end
end
