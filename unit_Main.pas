unit unit_Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics,Vcl.Controls, Vcl.Forms, Vcl.Dialogs,Vcl.StdCtrls,Vcl.ExtCtrls,Vcl.ComCtrls,
  Winapi.WebView2, Winapi.ActiveX,
  uWVBrowserBase, uWVBrowser,uWVWinControl, uWVWindowParent, uWVLoader,uWVCoreWebView2Args,
  uWVTypes,uWVTypeLibrary,System.JSON;

type
  Tfm_Mian = class(TForm)
    pgc_WVBroShow: TPageControl;
    tas_WebPage: TTabSheet;
    pan_Top: TPanel;
    Edt_WebPath: TEdit;
    tas_GetHTML: TTabSheet;
    meo_HTML: TMemo;
    ButtonLoad: TButton;
    ButtonGetHTML: TButton;
    Timer1: TTimer;
    WVBrowser1: TWVBrowser;
    stb_Meg: TStatusBar;
    Btn_GetId: TButton;
    Btn_FindInput: TButton;
    WVWindowParent1: TWVWindowParent;
    edt_Name: TEdit;
    edt_Position: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    edt_Email: TEdit;
    Label3: TLabel;
    btn_Sub: TButton;
    btn_Post: TButton;
    tas_meg: TTabSheet;
    meo_Msg: TMemo;
    tas_JspString: TTabSheet;
    meo_Script: TMemo;
    procedure ButtonLoadClick(Sender: TObject);
    procedure WVBrowser1AfterCreated(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure WVBrowser1RetrieveHTMLCompleted(Sender: TObject; aResult: Boolean;
      const aHTML: wvstring);
    procedure ButtonGetHTMLClick(Sender: TObject);
    procedure WVBrowser1NavigationCompleted(Sender: TObject;
      const aWebView: ICoreWebView2;
      const aArgs: ICoreWebView2NavigationCompletedEventArgs);
    procedure Btn_GetIdClick(Sender: TObject);
    procedure Btn_FindInputClick(Sender: TObject);
    procedure WVBrowser1ExecuteScriptCompleted(Sender: TObject;
      aErrorCode: HRESULT; const aResultObjectAsJson: wvstring;
      aExecutionID: Integer);
    procedure FormCreate(Sender: TObject);
    procedure PostDataToPage;
    procedure WVBrowser1WebResourceRequested(Sender: TObject;
      const aWebView: ICoreWebView2;
      const aArgs: ICoreWebView2WebResourceRequestedEventArgs);
    procedure btn_SubClick(Sender: TObject);
    procedure btn_PostClick(Sender: TObject);
    procedure WVBrowser1WebMessageReceived(Sender: TObject;
      const aWebView: ICoreWebView2;
      const aArgs: ICoreWebView2WebMessageReceivedEventArgs);
    procedure pgc_WVBroShowChange(Sender: TObject);
    //procedure WVBrowser1DocumentComplete(Sender: TObject; const URL: wvstring);
  private
    { Private declarations }
    //FStream  : TMemoryStream;
    //FCertSelectorFrm : TChildForm;
  public
    { Public declarations }
  end;

var
  fm_Mian: Tfm_Mian;
  getHTMLon:Boolean;//获取源代码开关
implementation

{$R *.dfm}


procedure Tfm_Mian.pgc_WVBroShowChange(Sender: TObject);
begin
  if pgc_WVBroShow.ActivePage = tas_WebPage then
  begin
    if not Assigned(WVBrowser1.CoreWebView2) then
    begin
      if GlobalWebView2Loader.InitializationError then   // 检查 WebView2 加载器初始化是否出错
        stb_Meg.Panels[0].Text := GlobalWebView2Loader.ErrorMessage //如果出错提示错误信息
      else if GlobalWebView2Loader.Initialized then    // 创建浏览器控件，并指定父窗口句柄
        WVBrowser1.CreateBrowser(WVWindowParent1.Handle)
      else
        Timer1.Enabled := True;
    end;
  end;
end;

procedure Tfm_Mian.PostDataToPage;
var
  URL: string;
  PostData: string;
  PostStream: TMemoryStream;
  Request: ICoreWebView2WebResourceRequest;
  Headers: ICoreWebView2HttpRequestHeaders;
begin
//  URL := 'http://localhost:3000/add';     // ←你的 API 地址
//  PostData :=
//    'name=张三&position=工程师&email=test@example.com';  // ←要提交的表单内容（URL编码）
//
//  // 把数据放进流
//  PostStream := TMemoryStream.Create;
//  try
//    PostStream.WriteBuffer(Pointer(PostData)^, Length(PostData));
//    PostStream.Position := 0;
//
//    // 创建请求对象
//    Request :=
//      WVBrowser1.CoreWebView2.Environment.CreateWebResourceRequest(
//        URL,
//        'POST',
//        PostStream,
//        'Content-Type: application/x-www-form1-urlencoded');
//
//    // 添加 header
//    Headers := Request.Headers;
//    Headers.Append('Accept', '*/*');
//
//    // 使用请求加载页面
//    WVBrowser1.NavigateWithWebResourceRequest(Request);
//
//  finally
//    PostStream.Free; // WebView2 在内部复制了流，不会影响请求
//  end;
end;

procedure Tfm_Mian.Btn_FindInputClick(Sender: TObject);
var
  script: wvstring;
begin
  // JS 脚本：遍历所有 input，找到 value="文本框3" 的元素，返回 outerHTML
  script :=
    'var inputs = document.getElementsByTagName("input");' +
    'var result = "";' +
    'for (var i=0; i<inputs.length; i++) {' +
    //'  if (inputs[i].value === "文本框3") {' +
    '    inputs[i].value="新文本111";' +
    '    result = inputs[i].outerHTML;' +
    //'    break;' +
    //'  }' +
    '}' +
    'result;';

  // 执行 JS
  WVBrowser1.ExecuteScript(script);
end;

procedure Tfm_Mian.Btn_GetIdClick(Sender: TObject);
var
  script: wvstring;
begin
  // 获取指定 ID 的元素内容
  script := 'document.getElementById("pagination").innerText = "新的内容 from Delphi";';

  //script := 'document.getElementById("editName").innerText = "新的内容 from Delphi";';
  // Delphi 13 + WebView4Delphi 旧版本使用 Retrieve HTML 方式获取结果
  WVBrowser1.ExecuteScript(script);
end;

procedure Tfm_Mian.btn_PostClick(Sender: TObject);
var
  script: wvstring;
begin
  script:='async function addEmployee() {'+
          '  const newEmployee = {'+
          '    id: UtilsModule.generateId(DataModule.getAllData().map((item) => item.id)),'+
          '    name: "'+edt_Name.Text+'",'+
          '    position: "'+edt_Position.Text+'",'+
          '    email: "'+edt_Email.Text+'",'+
          '  };'+
          '  const res = await fetch("/api/add", {'+
          '    method: "POST",'+
          '    headers: {'+
          '      "Content-Type": "application/json",'+
          '      Authorization: localStorage.getItem("token"),'+
          '    },'+
          '    body: JSON.stringify(newEmployee),'+
          '  });'+
          '  const txt = await res.text();'+
          '  console.log(txt);'+
          '  const total = DataModule.getAllData().length + 1;'+
          '  const pageSize = TableModule.getPageSize();'+
          '  const lastPage = Math.ceil(total / pageSize);'+
          '  await DataModule.loadData(lastPage);'+
          '  UtilsModule.showMessage("员工添加成功", "success");'+
          '  setTimeout(() => {'+
          '    TableModule.flashNewRow();'+
          '  }, 100);'+
          '  window.chrome.webview.postMessage({name: "Allen"});'+
          '  window.chrome.webview.postMessage("ssss");'+
          '}'+
          'addEmployee();';

  meo_Script.Text:=script;
  WVBrowser1.ExecuteScript(script);
end;


procedure Tfm_Mian.btn_SubClick(Sender: TObject);
var
  script: wvstring;
begin

  script := 'document.getElementById("nameInput").value = "'+edt_Name.Text+'";';
  script:=script+'document.getElementById("positionInput").value = "'+edt_Position.Text+'";';
  script:=script+'document.getElementById("emailInput").value = "'+edt_Email.Text+'";';
  script:=script+'document.getElementById("addBtn").click();';
  meo_Script.Text:=script;
  WVBrowser1.ExecuteScript(script);
end;

procedure Tfm_Mian.ButtonGetHTMLClick(Sender: TObject);
begin
  getHTMLon:=True;  //获取源代码开关打开
  WVBrowser1.RetrieveHTML;  // 获取当前网页的 HTML 源码 在WVBrowser1RetrieveHTMLCompleted事件得到源代码
end;

procedure Tfm_Mian.WVBrowser1ExecuteScriptCompleted(Sender: TObject;
  aErrorCode: HRESULT; const aResultObjectAsJson: wvstring;
  aExecutionID: Integer);
begin
meo_Msg.Lines.Append('WVBrowser1ExecuteScriptCompleted: '+aResultObjectAsJson);

end;

procedure Tfm_Mian.WVBrowser1NavigationCompleted(Sender: TObject;
  const aWebView: ICoreWebView2;
  const aArgs: ICoreWebView2NavigationCompletedEventArgs);
var
  TempAdapter : IStream;
begin
meo_Msg.Lines.Append('WVBrowser1NavigationCompleted: 页面加载完成，可以执行 JS 了');

//  try
//    if assigned(FStream) then
//      FStream.Clear
//     else
//      FStream := TMemoryStream.Create;
//
//    TempAdapter := TStreamAdapter.Create(FStream);
//
//    WVBrowser1.CapturePreview(COREWEBVIEW2_CAPTURE_PREVIEW_IMAGE_FORMAT_PNG, TempAdapter);
//    WVBrowser1.RetrieveHTML;
//  finally
//    TempAdapter := nil;
//  end;

end;

procedure Tfm_Mian.WVBrowser1RetrieveHTMLCompleted(Sender: TObject;
  aResult: Boolean; const aHTML: wvstring);
begin
//  if getHTMLon=False then Exit; //如果获取源代码开关关闭就不执行下面代码
//  if aResult then
//    Memo1.Lines.Text := aHTML
//  else
//    Memo1.Lines.Text := 'There was an error getting the HTML';
end;

procedure Tfm_Mian.WVBrowser1WebMessageReceived(Sender: TObject;
  const aWebView: ICoreWebView2;
  const aArgs: ICoreWebView2WebMessageReceivedEventArgs);
var
  pStr: PWideChar;
  msg: wvstring;

  jsonObj: TJSONObject;
begin
  try
    if aArgs.Get_webMessageAsJson(pStr) = S_OK then
    begin
      jsonObj := TJSONObject.ParseJSONValue(pStr) as TJSONObject;
      if jsonObj <> nil then
      begin
        meo_Msg.Lines.Add(TimeToStr(time())+' name=' + jsonObj.GetValue('name').Value)
      end;
    end;
  except

  end;

  try
    if aArgs.TryGetWebMessageAsString(pStr) = S_OK then     //:=aArgs.TryGetWebMessageAsString()
    begin
      msg := pStr;
      meo_Msg.Lines.Add('服务器返回: ' + msg);

    end;
  except

  end;

   //memo1.Text:=aArgs.TryGetWebMessageAsString() //.WebMessageAsString
  //ShowMessage('服务器返回: ' + aArgs.WebMessageAsString);
end;

procedure Tfm_Mian.WVBrowser1WebResourceRequested(Sender: TObject;
  const aWebView: ICoreWebView2;
  const aArgs: ICoreWebView2WebResourceRequestedEventArgs);
var
  Req : ICoreWebView2WebResourceRequest;
  URI : wvstring;
  Method : wvstring;
  DataStream : IStream;
  Buf: array[0..4095] of Byte;
  ReadCount: ULONG;
  TempBytes: TBytes;
  PostBody: string;
  raw: PWideChar;
  Response: ICoreWebView2WebResourceResponse;
begin
  aArgs.get_Request(Req);
  // 读取 URI
  if Succeeded(Req.Get_uri(raw)) then
  begin
    URI := raw;
    CoTaskMemFree(raw);   // ❗ 必须释放
  end;

  // 读取 Method
  if Succeeded(Req.Get_method(raw)) then
  begin
    Method := raw;
    CoTaskMemFree(raw);   // ❗ 必须释放
  end;
  ShowMessage('URI = ' + Uri);
  ShowMessage('Method = ' + Method);
  // 判断是否为 /add 或 /edit
  if (Method = 'POST') and
     ((Pos('/api/add', URI) > 0) or (Pos('/api/edit', URI) > 0)) then
  begin
    // 读取 POST Body
    Req.get_Content(DataStream);

    PostBody := '';
    repeat
      DataStream.Read(@Buf, SizeOf(Buf),@ReadCount);

      if ReadCount > 0 then
      begin
        SetLength(TempBytes, ReadCount);
        Move(Buf, TempBytes[0], ReadCount);
        PostBody := PostBody + TEncoding.UTF8.GetString(TempBytes);
      end;
    until ReadCount = 0;

    ShowMessage('收到 JSON POST:' + sLineBreak + PostBody);

    // 这里你可以保存到文件 或 数据库
    // 我这里演示返回成功 JSON
    if Succeeded(WVBrowser1.CoreWebView2.Environment.CreateWebResourceResponse(
         nil,                      // 数据流
         200,                      // HTTP 状态码
         'OK',                     // 状态文本
         'Content-Type: application/json', // Header
         Response                  // out 参数
       )) then
    begin
      aArgs.Set_Response(Response);
    end;
  end;

end;

procedure Tfm_Mian.ButtonLoadClick(Sender: TObject);
begin
  WVBrowser1.Navigate(Edt_WebPath.Text); // 加载网页
end;

procedure Tfm_Mian.WVBrowser1AfterCreated(Sender: TObject);
begin
  WVWindowParent1.UpdateSize; // 更新浏览器窗口大小，确保浏览器控件填充父窗口
  WVBrowser1.CoreWebView2.Settings.Set_AreHostObjectsAllowed(1);
  WVBrowser1.CoreWebView2.Settings.Set_IsWebMessageEnabled(1);

end;

procedure Tfm_Mian.FormCreate(Sender: TObject);
begin
  getHTMLon:=False;// 先关闭获取HTML源代码
  Timer1.Enabled:=False; // 先关闭定时器，避免重复触发
  pgc_WVBroShowChange(nil); //
end;

procedure Tfm_Mian.FormShow(Sender: TObject);
begin
  WVWindowParent1.Browser := WVBrowser1;

end;

procedure Tfm_Mian.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := False;    // 先关闭定时器，避免重复触发
  if GlobalWebView2Loader.Initialized then  // 创建浏览器控件，并指定父窗口句柄
    WVBrowser1.CreateBrowser(WVWindowParent1.Handle)
   else
    Timer1.Enabled := True;
end;

// 程序初始化部分，全局 WebView2 加载器配置
initialization
// 程序初始化部分，全局 WebView2 加载器配置
  GlobalWebView2Loader:= TWVLoader.Create(nil);
  // 设置 WebView2 用户数据缓存路径，防止使用默认路径
  GlobalWebView2Loader.UserDataFolder := ExtractFileDir(Application.ExeName) + '\CustomCache';
  // 设置 WebView2 用户数据缓存路径，防止使用默认路径
  GlobalWebView2Loader.StartWebView2;

end.
