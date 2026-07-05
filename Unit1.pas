unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Clipbrd;

type
  TGeneratePassword = class(TForm)
    edtLength: TEdit;
    chkUpper: TCheckBox;
    chkLower: TCheckBox;
    chkDigits: TCheckBox;
    chkSpecial: TCheckBox;
    edtPassword: TEdit;
    btnGenerate: TButton;
    btnCopy: TButton;
    procedure btnHalloWordClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnGenerateClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  GeneratePassword: TGeneratePassword;

implementation

{$R *.dfm}


procedure TGeneratePassword.btnCopyClick(Sender: TObject);
begin
if edtPassword.Text <> '' then
  begin
    Clipboard.AsText := edtPassword.Text;
    ShowMessage('Passwort in Zwischenablage kopiert!');
  end
  else
    ShowMessage('Kein Passwort zum Kopieren vorhanden.');
end;

procedure TGeneratePassword.btnGenerateClick(Sender: TObject);
const
  UPPER = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  LOWER = 'abcdefghijklmnopqrstuvwxyz';
  DIGITS = '0123456789';
  SPECIAL = '!@#$%^&*()-_=+[]{}<>?';
var
  CharPool: string;
  Result: string;
  PwLength: Integer;
  i: Integer;
begin
  if not TryStrToInt(edtLength.Text, PwLength) or (PwLength <= 0) then
  begin
    ShowMessage('Bitte eine gültige Länge (positive Zahl) eingeben!');
    Exit;
  end;

  CharPool := '';
  if chkUpper.Checked then
    CharPool := CharPool + UPPER;
  if chkLower.Checked then
    CharPool := CharPool + LOWER;
  if chkDigits.Checked then
    CharPool := CharPool + DIGITS;
  if chkSpecial.Checked then
    CharPool := CharPool + SPECIAL;

  if CharPool = '' then
  begin
    ShowMessage('Bitte mindestens eine Zeichenart auswählen!');
    Exit;
  end;

  Randomize;
  Result := '';
  for i := 1 to PwLength do
    Result := Result + CharPool[Random(Length(CharPool)) + 1];

  edtPassword.Text := Result;
end;


procedure TGeneratePassword.btnHalloWordClick(Sender: TObject);
begin
ShowMessage('Hallo Welt');
end;

procedure TGeneratePassword.FormCreate(Sender: TObject);
begin
edtLength.Text := '12';
chkUpper.Checked := True;
chkLower.Checked := True;
chkDigits.Checked :=True;
chkSpecial.Checked := False;
edtPassword.ReadOnly := True;
end;

end.
