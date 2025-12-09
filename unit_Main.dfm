object fm_Mian: Tfm_Mian
  Left = 0
  Top = 0
  Caption = 'WVBrowserProject'
  ClientHeight = 577
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #24494#36719#38597#40657
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 19
  object pgc_WVBroShow: TPageControl
    Left = 0
    Top = 105
    Width = 900
    Height = 453
    ActivePage = tas_JspString
    Align = alClient
    TabOrder = 1
    OnChange = pgc_WVBroShowChange
    object tas_WebPage: TTabSheet
      Caption = 'WebPage'
      object WVWindowParent1: TWVWindowParent
        Left = 0
        Top = 0
        Width = 892
        Height = 419
        Align = alClient
        TabOrder = 0
        Browser = WVBrowser1
      end
    end
    object tas_GetHTML: TTabSheet
      Caption = 'GetHTML'
      ImageIndex = 1
      object meo_HTML: TMemo
        Left = 0
        Top = 0
        Width = 892
        Height = 419
        Align = alClient
        Lines.Strings = (
          'Memo1')
        TabOrder = 0
      end
    end
    object tas_meg: TTabSheet
      Caption = #32593#39029#36820#22238'meg'
      ImageIndex = 3
      object meo_Msg: TMemo
        Left = 0
        Top = 0
        Width = 892
        Height = 419
        Align = alClient
        Lines.Strings = (
          'Memo2')
        TabOrder = 0
      end
    end
    object tas_JspString: TTabSheet
      Caption = 'tas_JspString'
      ImageIndex = 3
      object meo_Script: TMemo
        Left = 0
        Top = 0
        Width = 892
        Height = 419
        Align = alClient
        Lines.Strings = (
          'Memo2')
        TabOrder = 0
      end
    end
  end
  object pan_Top: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 105
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 72
      Width = 29
      Height = 19
      Caption = #22995#21517':'
    end
    object Label2: TLabel
      Left = 178
      Top = 72
      Width = 29
      Height = 19
      Caption = #32844#31216':'
    end
    object Label3: TLabel
      Left = 338
      Top = 72
      Width = 29
      Height = 19
      Caption = #37038#31665':'
    end
    object Edt_WebPath: TEdit
      Left = 4
      Top = 3
      Width = 309
      Height = 27
      TabOrder = 0
      Text = 'https://employeelist-chen77477.inscode.cc/'
    end
    object ButtonLoad: TButton
      Left = 319
      Top = 4
      Width = 98
      Height = 25
      Caption = 'ButtonLoad'
      TabOrder = 1
      OnClick = ButtonLoadClick
    end
    object ButtonGetHTML: TButton
      Left = 423
      Top = 4
      Width = 113
      Height = 25
      Caption = 'ButtonGetHTML'
      TabOrder = 2
      OnClick = ButtonGetHTMLClick
    end
    object Btn_GetId: TButton
      Left = 131
      Top = 36
      Width = 75
      Height = 25
      Caption = 'GetId'
      TabOrder = 4
      OnClick = Btn_GetIdClick
    end
    object Btn_FindInput: TButton
      Left = 14
      Top = 36
      Width = 111
      Height = 25
      Caption = 'Btn_FindInput'
      TabOrder = 3
      OnClick = Btn_FindInputClick
    end
    object edt_Name: TEdit
      Left = 51
      Top = 66
      Width = 121
      Height = 27
      TabOrder = 5
      Text = 'ggg'
    end
    object edt_Position: TEdit
      Left = 213
      Top = 66
      Width = 121
      Height = 27
      TabOrder = 6
      Text = '1111'
    end
    object edt_Email: TEdit
      Left = 373
      Top = 66
      Width = 121
      Height = 27
      TabOrder = 7
      Text = '11@qq.com'
    end
    object btn_Sub: TButton
      Left = 500
      Top = 67
      Width = 75
      Height = 25
      Caption = #25552#20132
      TabOrder = 8
      OnClick = btn_SubClick
    end
    object btn_Post: TButton
      Left = 581
      Top = 67
      Width = 75
      Height = 25
      Caption = 'Post'
      TabOrder = 9
      OnClick = btn_PostClick
    end
  end
  object stb_Meg: TStatusBar
    Left = 0
    Top = 558
    Width = 900
    Height = 19
    Panels = <
      item
        Width = 1000
      end>
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 80
    Top = 136
  end
  object WVBrowser1: TWVBrowser
    TargetCompatibleBrowserVersion = '142.0.3595.46'
    AllowSingleSignOnUsingOSPrimaryAccount = False
    OnAfterCreated = WVBrowser1AfterCreated
    OnExecuteScriptCompleted = WVBrowser1ExecuteScriptCompleted
    OnNavigationCompleted = WVBrowser1NavigationCompleted
    OnWebResourceRequested = WVBrowser1WebResourceRequested
    OnWebMessageReceived = WVBrowser1WebMessageReceived
    OnRetrieveHTMLCompleted = WVBrowser1RetrieveHTMLCompleted
    Left = 32
    Top = 136
  end
end
