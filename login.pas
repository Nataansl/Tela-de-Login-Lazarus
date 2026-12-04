unit Login;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TfrnLogin }

  TfrnLogin = class(TForm)
    btnEntrar: TButton;
    btnSair: TButton;
    chkMostrarSenha: TCheckBox;
    edtSenha: TEdit;
    edtUsuario: TEdit;
    imgNome: TImage;
    imgSenha: TImage;
    imgTelaLogin: TImage;
    lblMensagem: TLabel;
    lblSenha: TLabel;
    lblSubtitulo: TLabel;
    lblTitulo: TLabel;
    lblUsuario: TLabel;
    pnlLogin: TPanel;
    procedure btnEntrarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure chkMostrarSenhaChange(Sender: TObject);
    procedure edtCampoChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    function CamposPreenchidos: Boolean;
    function CredenciaisValidas(const AUsuario, ASenha: string): Boolean;
    procedure ExibirMensagem(const AMensagem: string);
    procedure OcultarMensagem;
    procedure LimparSenha;
  end;

var
  frnLogin: TfrnLogin;

implementation

{$R *.lfm}

{ Eventos }

procedure TfrnLogin.FormCreate(Sender: TObject);
begin
  OcultarMensagem;
end;

procedure TfrnLogin.FormShow(Sender: TObject);
begin
  edtUsuario.SetFocus;
end;

procedure TfrnLogin.btnEntrarClick(Sender: TObject);
begin
  if not CamposPreenchidos then
    Exit;

  if CredenciaisValidas(Trim(edtUsuario.Text), edtSenha.Text) then
    ShowMessage('Login realizado com sucesso!')
  else
  begin
    ShowMessage('Credenciais incorretas.');
    LimparSenha;
  end;
end;

procedure TfrnLogin.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrnLogin.chkMostrarSenhaChange(Sender: TObject);
begin
  if chkMostrarSenha.Checked then
    edtSenha.EchoMode := emNormal
  else
    edtSenha.EchoMode := emPassword;
end;

procedure TfrnLogin.edtCampoChange(Sender: TObject);
begin
  OcultarMensagem;
end;

function TfrnLogin.CamposPreenchidos: Boolean;
begin
  Result := False;

  if Trim(edtUsuario.Text) = '' then
  begin
    ExibirMensagem('Informe o usuário.');
    edtUsuario.SetFocus;
    Exit;
  end;

  if edtSenha.Text = '' then
  begin
    ExibirMensagem('Informe a senha.');
    edtSenha.SetFocus;
    Exit;
  end;

  Result := True;
end;

function TfrnLogin.CredenciaisValidas(const AUsuario, ASenha: string): Boolean;
begin
  Result := SameText(AUsuario, 'Admin') and (ASenha = 'Teste');
end;

procedure TfrnLogin.ExibirMensagem(const AMensagem: string);
begin
  lblMensagem.Caption := AMensagem;
  lblMensagem.Visible := True;
end;

procedure TfrnLogin.OcultarMensagem;
begin
  lblMensagem.Visible := False;
end;

procedure TfrnLogin.LimparSenha;
begin
  edtSenha.Clear;
  edtSenha.SetFocus;
end;

end.
