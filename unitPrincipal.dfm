object formPrincipal: TformPrincipal
  Left = 551
  Top = 249
  Caption = 'Sistema de Controle de Estoque - Rem'#233'dios'
  ClientHeight = 472
  ClientWidth = 809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = Menu
  Position = poScreenCenter
  TextHeight = 15
  object Label1: TLabel
    AlignWithMargins = True
    Left = 256
    Top = 208
    Width = 374
    Height = 55
    Alignment = taCenter
    Caption = 'Estoque de Rem'#233'dios'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Menu: TMainMenu
    Left = 24
    Top = 24
    object Sistema1: TMenuItem
      Caption = 'Sistema'
      object Sair1: TMenuItem
        Caption = 'Sair'
        OnClick = Sair1Click
      end
    end
    object Cadastros1: TMenuItem
      Caption = 'Cadastros'
      object CadastrodeProduto1: TMenuItem
        Caption = 'Cadastro de Produto'
        OnClick = CadastrodeProduto1Click
      end
    end
    object Movimentaes1: TMenuItem
      Caption = 'Movimenta'#231#245'es'
      object GerenciarMovimentaes1: TMenuItem
        Caption = 'Gerenciar Movimenta'#231#245'es'
        OnClick = GerenciarMovimentaes1Click
      end
      object CosultarMovimentaes1: TMenuItem
        Caption = 'Cosultar Movimenta'#231#245'es'
        OnClick = CosultarMovimentaes1Click
      end
    end
  end
end
