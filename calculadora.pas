unit calculadora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    edtDisplay: TEdit;
    btn0: TButton;
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    btn4: TButton;
    btn5: TButton;
    btn6: TButton;
    btn7: TButton;
    btn8: TButton;
    btn9: TButton;
    btnSoma: TButton;
    btnSub: TButton;
    btnMult: TButton;
    btnDiv: TButton;
    btnIgual: TButton;
    btnLimpar: TButton;

    procedure btnNumeroClick(Sender: TObject);
    procedure btnOperacaoClick(Sender: TObject);
    procedure btnIgualClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    FValor1: Double;
    FOperacao: string;
    FLimparTela: Boolean;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}


procedure TForm1.btnNumeroClick(Sender: TObject);
begin
  if FLimparTela then
  begin
    edtDisplay.Text := '';
    FLimparTela := False;
  end;

  edtDisplay.Text := edtDisplay.Text + (Sender as TButton).Caption;
end;


procedure TForm1.btnOperacaoClick(Sender: TObject);
begin
  if edtDisplay.Text <> '' then
  begin
    FValor1 := StrToFloat(edtDisplay.Text);
    FOperacao := (Sender as TButton).Caption;
    FLimparTela := True;
  end;
end;


procedure TForm1.btnIgualClick(Sender: TObject);
var
  vValor2, vResultado: Double;
begin
  if (edtDisplay.Text <> '') and (FOperacao <> '') then
  begin
    vValor2 := StrToFloat(edtDisplay.Text);
    vResultado := 0;

    if FOperacao = '+' then
      vResultado := FValor1 + vValor2
    else if FOperacao = '-' then
      vResultado := FValor1 - vValor2
    else if FOperacao = '*' then
      vResultado := FValor1 * vValor2
    else if FOperacao = '/' then
    begin
      if vValor2 <> 0 then
        vResultado := FValor1 / vValor2
      else
      begin
        ShowMessage('Divisão por zero não é permitida!');
        Exit;
      end;
    end;

    edtDisplay.Text := FloatToStr(vResultado);
    FOperacao := '';
    FLimparTela := True;
  end;
end;

procedure TForm1.btnLimparClick(Sender: TObject);
begin
  edtDisplay.Text := '';
  FValor1 := 0;
  FOperacao := '';
  FLimparTela := False;
end;

end.
