unit InOutView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, StdCtrls, Grids, Buttons, DBGrids, DB, ADODB,
  ScktComp, unitModbus, DBCtrls, DBCGrids;

type
  TForm1 = class(TForm)
    btnStartQuery: TButton;
    cbLoopQuery: TCheckBox;
    edQueryPeriod: TEdit;
    Label1: TLabel;
    StringGridInputPorts: TStringGrid;
    Label2: TLabel;
    Label3: TLabel;
    StringGridOutputPorts: TStringGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    TimerPortsQuery: TTimer;
    DBGrid1: TDBGrid;
    ADOConnection1: TADOConnection;
    ADODataSet1: TADODataSet;
    DataSource1: TDataSource;
    Label4: TLabel;
    lbName: TLabel;
    Label6: TLabel;
    lbIpAddr: TLabel;
    BitBtnConnect: TBitBtn;
    Label8: TLabel;
    EditTCPPort: TEdit;
    ClientSocket1: TClientSocket;
    mmConnectionLog: TMemo;
    rgModbusType: TRadioGroup;
    edDeviceAddress: TEdit;
    Label5: TLabel;
    btnDebug: TButton;
    Label7: TLabel;
    edStartReg16: TEdit;
    strGridFunc16: TStringGrid;
    Label9: TLabel;
    edNumReg: TEdit;
    btnPrepareTab: TButton;
    btnGoFunc16: TButton;
    cbWriteLog: TCheckBox;
    PageControl2: TPageControl;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    PageControl3: TPageControl;
    TabSheet6: TTabSheet;
    TabSheetPsp: TTabSheet;
    DBNavigator1: TDBNavigator;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    DBCtrlGrid1: TDBCtrlGrid;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure btnStartQueryClick(Sender: TObject);
    procedure TimerPortsQueryTimer(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure BitBtnConnectClick(Sender: TObject);
    procedure ClientSocket1Connect(Sender: TObject; Socket: TCustomWinSocket);
    procedure ClientSocket1Disconnect(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure ClientSocket1Error(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure ClientSocket1Read(Sender: TObject; Socket: TCustomWinSocket);
    procedure btnDebugClick(Sender: TObject);
    procedure btnPrepareTabClick(Sender: TObject);
    procedure btnGoFunc16Click(Sender: TObject);
    procedure ClientSocket1Connecting(Sender: TObject;
      Socket: TCustomWinSocket);
    procedure TabSheet2Enter(Sender: TObject);
    procedure cbLoopQueryClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);

  private
    { Private declarations }
  var
    outputs_on: array [1 .. 8] of boolean;
    outBitBtns: array [1 .. 8] of TBitBtn;
    connection, flag, key: boolean;
    modbus: TModbus;
    iii: byte;
    f, ferr : TextFile;
    procedure SendBuffer(fc: byte; start_addr, number: word);
    procedure SendBuffers3;
    procedure ParseInBuffer(var buf: array of byte; debug: boolean);
    procedure print_buf(var buf: array of byte);
    procedure log(s: string);
    procedure CloseTCPConnection;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BitBtn1Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn1.Kind = bkYes then
  begin
    outputs_on[1] := false;
    BitBtn1.Kind := bkNo;
    BitBtn1.Caption := 'Выкл';
    x := 256
  end
  else
  begin
    outputs_on[1] := true;
    BitBtn1.Kind := bkYes;
    BitBtn1.Caption := 'Вкл';
    x := 1
  end;
  // процедура отправки 6 с адр. 512 , x - в качестве регистра.
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn2Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn2.Kind = bkYes then
  begin
    outputs_on[2] := false;
    BitBtn2.Kind := bkNo;
    BitBtn2.Caption := 'Выкл';
    x := 512
  end
  else
  begin
    outputs_on[2] := true;
    BitBtn2.Kind := bkYes;
    BitBtn2.Caption := 'Вкл';
    x := 2
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn3Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn3.Kind = bkYes then
  begin
    outputs_on[3] := false;
    BitBtn3.Kind := bkNo;
    BitBtn3.Caption := 'Выкл';
    x := 1024;
  end
  else
  begin
    outputs_on[3] := true;
    BitBtn3.Kind := bkYes;
    BitBtn3.Caption := 'Вкл';
    x := 4
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn4Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn4.Kind = bkYes then
  begin
    outputs_on[4] := false;
    BitBtn4.Kind := bkNo;
    BitBtn4.Caption := 'Выкл';
    x := 2048
  end
  else
  begin
    outputs_on[4] := true;
    BitBtn4.Kind := bkYes;
    BitBtn4.Caption := 'Вкл';
    x := 8
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn5Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn5.Kind = bkYes then
  begin
    outputs_on[5] := false;
    BitBtn5.Kind := bkNo;
    BitBtn5.Caption := 'Выкл';
    x := 4096;
  end
  else
  begin
    outputs_on[5] := true;
    BitBtn5.Kind := bkYes;
    BitBtn5.Caption := 'Вкл';
    x := 16
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn6Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn6.Kind = bkYes then
  begin
    outputs_on[6] := false;
    BitBtn6.Kind := bkNo;
    BitBtn6.Caption := 'Выкл';
    x := 8192
  end
  else
  begin
    outputs_on[6] := true;
    BitBtn6.Kind := bkYes;
    BitBtn6.Caption := 'Вкл';
    x := 32
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn7Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn7.Kind = bkYes then
  begin
    outputs_on[7] := false;
    BitBtn7.Kind := bkNo;
    BitBtn7.Caption := 'Выкл';
    x := 16384
  end
  else
  begin
    outputs_on[7] := true;
    BitBtn7.Kind := bkYes;
    BitBtn7.Caption := 'Вкл';
    x := 64
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.BitBtn8Click(Sender: TObject);
var
  x: word;
begin
  if BitBtn8.Kind = bkYes then
  begin
    outputs_on[8] := false;
    BitBtn8.Kind := bkNo;
    BitBtn8.Caption := 'Выкл';
    x := 32768
  end
  else
  begin
    outputs_on[8] := true;
    BitBtn8.Kind := bkYes;
    BitBtn8.Caption := 'Вкл';
    x := 128
  end;
  SendBuffer(6, 512, x)
end;

procedure TForm1.CloseTCPConnection;
begin
  try
    TimerPortsQuery.Enabled := false;
    cbLoopQuery.Checked := false;
    btnStartQuery.Caption := 'Начать опрос';
    BitBtnConnect.Kind := bkNo;
    BitBtnConnect.Caption := 'Нет соединения';
    connection := false
  finally
    ClientSocket1.Close
  end;
end;

procedure TForm1.BitBtnConnectClick(Sender: TObject);
var
  unit_id, port: Integer;
begin
  if TryStrToInt(edDeviceAddress.Text, unit_id) then
    if (unit_id > -1) and (unit_id < 248) then
      modbus.SetUnitId(unit_id)
    else
    begin
      MessageDlg('Введите корректный адрес устройства от 0 до 247', mtError,
        [mbOk], 0);
      Exit
    end
    else
    begin
      MessageDlg('Введите корректный адрес устройства от 0 до 247', mtError,
        [mbOk], 0);
      Exit
    end;

  if rgModbusType.Items[rgModbusType.ItemIndex] = 'TCP' then
  begin
    modbus.SetModbusType(TModbusType.TCP);
    if ClientSocket1.Active then
      CloseTCPConnection
    else
    begin
      if TryStrToInt(EditTCPPort.Text, port) then
        if port > 0 then
        begin
          ClientSocket1.Host := lbIpAddr.Caption;
          ClientSocket1.port := port;
          ClientSocket1.Open;
          BitBtnConnect.Kind := bkIgnore;
          BitBtnConnect.Caption := 'Установка соединения...'
        end
        else
          MessageDlg('Номер TCP порта - это число от 1 до 65535', mtError,
            [mbOk], 0)
        else
          MessageDlg('Номер TCP порта - это число от 1 до 65535', mtError,
            [mbOk], 0);
    end
  end;
  if rgModbusType.Items[rgModbusType.ItemIndex] = 'RTU' then
  begin
    MessageDlg('К сожалению, RTU пока ещё не реализовано.', mtError, [mbOk], 0);
  end;
end;

procedure TForm1.log(s: string);
begin
  mmConnectionLog.Lines.Add(s);
  if cbWriteLog.Checked then
    WriteLn(f, s)
end;

procedure TForm1.SendBuffer(fc: byte; start_addr, number: word);
begin
  modbus.CreateMBfuncBuffer(fc, start_addr, number);
  log(TimeToStr(Time) + ' Отправляется сообщение ');
  log(modbus.PrintOutBuf);
  if rgModbusType.Items[rgModbusType.ItemIndex] = 'TCP' then
    if ClientSocket1.Socket.Connected then
      ClientSocket1.Socket.SendBuf(modbus.GetOutBuffer^,
        modbus.GetOutBufferLength)
    else
      log(TimeToStr(Time) + ' Ошибка: нет соединения с устройством.');
  // if rgModbusType.Items[rgModbusType.ItemIndex] = 'RTU' then
end;

(* Кнопка для проверки без подключения к устройству *)
procedure TForm1.btnDebugClick(Sender: TObject);
const
  a: array [0 .. 72] of byte = ($00, $01, $00, $00, $00, $43, $00, $03, $40,
    $09, $C5, $00, $00, $09, $C6, $00, $00, $09, $C7, $00, $00, $09, $C8,
    $00, $00, $09, $C9, $00, $00, $09, $CA, $00, $00, $09, $CB, $00, $00,
    $09, $CC, $00, $00, $09, $CD, $00, $00, $09, $CE, $00, $00, $09, $CF,
    $00, $00, $09, $D0, $00, $00, $09, $D1, $00, $00, $09, $D2, $00, $00,
    $09, $D3, $00, $00, $09, $D4, $00, $00);
var
  b: array of byte;
  i: Integer;
begin
  SetLength(b, 73);
  for i := 0 to 72 do
    b[i] := a[i];
  ParseInBuffer(b, true)
end;

procedure TForm1.btnGoFunc16Click(Sender: TObject);
var
  arr: array [1 .. 1024] of word;
  i, n: word;
  k: Integer;
begin
  if not ClientSocket1.Active then
  begin
    MessageDlg('Сначала установите соединение.', mtError, [mbOk], 0);
    Exit
  end;
  n := strGridFunc16.RowCount - 1;
  for i := 1 to n do
  begin
    if TryStrToInt(strGridFunc16.Cells[1, i], k) then
      arr[i] := k
    else
    begin
      MessageDlg('В таблицу надо вводить только числа.', mtError, [mbOk], 0);
      Exit
    end;
  end;

  try
    modbus.SetRegValues (n, arr);
    SendBuffer(16, StrToInt(edStartReg16.Text), StrToInt(edNumReg.Text))
  except
    on EAccessViolation do
    begin
      ShowMessage('btnGoFunc16Click: ошибка доступа к памяти');
      CloseTCPConnection
    end;
    on EStackOverflow do
    begin
      ShowMessage('btnGoFunc16Click: переполнение стека памяти');
      CloseTCPConnection
    end;
    on ERangeError do
    begin
      ShowMessage('btnGoFunc16Click: выход значения за границы допустимого диапазона');
      CloseTCPConnection
    end;
    on E : Exception do
    begin
      ShowMessage('btnGoFunc16Click: ' + E.Message + '; ' + E.ToString);
      CloseTCPConnection
    end;
  end;
end;

procedure TForm1.btnPrepareTabClick(Sender: TObject);
var
  i, k, reg: Integer;
begin
  if not TryStrToInt(edNumReg.Text, k) then
  begin
    MessageDlg('Количество регистров - это целое положительное число.',
      mtError, [mbOk], 0);
    Exit
  end;
  if not TryStrToInt(edStartReg16.Text, reg) then
  begin
    MessageDlg('Адрес первого регистра - это целое положительное число.',
      mtError, [mbOk], 0);
    Exit
  end;
  with strGridFunc16 do
  begin
    RowCount := k + 1;
    Cells[0, 0] := 'Регистр';
    Cells[1, 0] := 'Значение';
    for i := 1 to RowCount - 1 do
    begin
      Cells[0, i] := IntToStr(reg);
      inc(reg)
    end
  end
end;

procedure TForm1.btnStartQueryClick(Sender: TObject);
var
  Time: Integer;
begin
  if not ClientSocket1.Active then
  begin
    MessageDlg('Сначала установите соединение.', mtError, [mbOk], 0);
    Exit
  end;
  (* Если таймер работает, то останавливаем опрос *)
  if TimerPortsQuery.Enabled then
  begin
    TimerPortsQuery.Enabled := false;
    cbLoopQuery.Checked := false;
    btnStartQuery.Caption := 'Начать опрос'
  end
  else if cbLoopQuery.Checked then
  begin
    if TryStrToInt(edQueryPeriod.Text, Time) then
      if Time > 0 then
      begin
        btnStartQuery.Caption := 'Завершить опрос';
        TimerPortsQuery.Interval := Time * 1000;
      end
      else
      begin
        MessageDlg('Введите ненулевое время в секундах', mtError, [mbOk], 0);
        cbLoopQuery.Checked := false
      end
      else
      begin
        MessageDlg('Введите ненулевое время в секундах', mtError, [mbOk], 0);
        cbLoopQuery.Checked := false
      end;
    TimerPortsQuery.Enabled := cbLoopQuery.Checked;
  end
  else
  begin
    key := true;
    TimerPortsQuery.Interval := 1000;
    TimerPortsQuery.Enabled := true
  end
end;

procedure TForm1.cbLoopQueryClick(Sender: TObject);
begin
  TimerPortsQuery.Enabled := false;
  btnStartQuery.Caption := 'Начать опрос'
end;

procedure TForm1.ClientSocket1Connect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  log(TimeToStr(Time) + ' Устройство ' + lbName.Caption + ' : ' +
      ClientSocket1.Socket.RemoteHost +
      ' [' + ClientSocket1.Socket.RemoteAddress + ':' + IntToStr
      (ClientSocket1.Socket.RemotePort) + '] подключено успешно.');
  BitBtnConnect.Kind := bkYes;
  BitBtnConnect.Caption := 'Соединение установлено'
end;

procedure TForm1.ClientSocket1Connecting(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  log(TimeToStr(Time) + ' Попытка соединения с устройством ' +
      lbName.Caption + ' c ip-адресом ' +
      lbIpAddr.Caption + ' через TCP порт ' + EditTCPPort.Text + '  ...')
end;

procedure TForm1.ClientSocket1Disconnect(Sender: TObject;
  Socket: TCustomWinSocket);
begin
  try
    log(TimeToStr(Time) + ' Соединение с устройством ' +
        lbName.Caption + ' c ip-адресом ' +
        lbIpAddr.Caption + ' через TCP порт ' +
        EditTCPPort.Text +' разорвано.');
  finally
    CloseTCPConnection
  end
end;

procedure TForm1.ClientSocket1Error(Sender: TObject; Socket: TCustomWinSocket;
  ErrorEvent: TErrorEvent; var ErrorCode: Integer);
var s : string;
begin
  if ErrorEvent = eeConnect then
  begin
    s := TimeToStr(Time) + ' Ошибка соединения с устройством ' +
         lbName.Caption + ' c ip-адресом ' +
         lbIpAddr.Caption + ' через TCP порт ' + EditTCPPort.Text;
    log(s);
    WriteLn(ferr, s);
    CloseTCPConnection
  end;
  ErrorCode := 0
end;

procedure TForm1.print_buf(var buf: array of byte);
var
  s: String;
  i: Integer;
begin
  s := '';
  for i := Low(buf) to High(buf) do
    s := s + ' ' + IntToHex(buf[i], 2);
  log(s);
end;

procedure TForm1.ParseInBuffer(var buf: array of byte; debug: boolean);
var
  n, p1, p2, i: Integer;
  lamp, x: byte;
  m, m2: word;
  input_values: array [1 .. 19] of Cardinal;
begin
  n := 0;
  p1 := 0;
  lamp := 0;
  if debug then
    print_buf(buf);
  for i := Low(buf) to High(buf) do
    if (buf[i] = $00) and (buf[i + 1] = $03) then
    begin
      n := buf[i + 2];
      p1 := i + 3;
      if n = $02 then
        lamp := buf[p1 + 1];
      break
    end;

  if n = $4C then
  begin
    (* Разбор ответов на команду 03 для Входов *)
    p2 := p1 + n;
    i := p1;
    while i < p2 do
    begin
      x := buf[i];
      buf[i] := buf[i + 1];
      buf[i + 1] := x;
      i := i + 2
    end;
    if debug then
      print_buf(buf);
    i := p1;
    while i < p2 do
    begin
      buf[i - p1] := buf[i];
      inc(i)
    end;
    if debug then
      print_buf(buf);
    CopyMemory(@input_values, @buf, n);
    if debug then
      for i := low(input_values) to high(input_values) do
        log(IntToStr(i) + '.  ' + IntToStr(input_values[i]));
    with StringGridInputPorts do
      for i := 1 to RowCount - 1 do
      begin
        if i = 1 then
          Cells[1, i] := FloatToStr(input_values[i] / 10);
        if (i = 2) or (i = 3) then
          Cells[1, i] := FloatToStr(input_values[i] / 1000);
        if i > 3 then
          Cells[1, i] := IntToStr(input_values[i]);
        if (i > 4) and (i < 15) then
        begin
          m2 :=input_values[i] mod 1000;
          m := StrToInt(Cells[2, i]);
          if m2 > m then
            Cells[2, i] := IntToStr(m2)
        end
      end;
  end;

  if n = $02 then
  begin
    for i := 1 to 8 do
      outputs_on[i] := (((lamp shr (i - 1)) and 1) <> 0);
    // outputs_on[i]:= ((lamp and (1 shl i)) <> 0);
    with StringGridOutputPorts do
      for i := 1 to RowCount - 1 do
        if outputs_on[i] then
        begin
          Cells[1, i] := '1';
          outBitBtns[i].Kind := bkYes;
          outBitBtns[i].Caption := 'Вкл'
        end
        else
        begin
          Cells[1, i] := '0';
          outBitBtns[i].Kind := bkNo;
          outBitBtns[i].Caption := 'Выкл'
        end;
  end;
end;

procedure TForm1.ClientSocket1Read(Sender: TObject; Socket: TCustomWinSocket);
var
  in_buf: array of byte;
  i, len: Integer;
begin
  log(TimeToStr(Time) + ' Сообщение от уcтройства:');
  if not ClientSocket1.Socket.Connected then
  begin
    log(TimeToStr(Time) + ' Потеряно соединение в процессе чтения.');
    Exit
  end;
  len := ClientSocket1.Socket.ReceiveLength;
  if len <= 0 then
  begin
    log(TimeToStr(Time) + ' Получены данные нулевой длины');
    Exit;
  end;
  SetLength(in_buf, len);
  i := ClientSocket1.Socket.ReceiveBuf(in_buf[0], len);
  if i <> len then
  begin
    log(TimeToStr(Time) + ' Error: i=' + IntToStr(i) + ' len=' + IntToStr(len));
    Exit;
  end;
  print_buf(in_buf);
  ParseInBuffer(in_buf, false);
end;

procedure TForm1.DBGrid1CellClick(Column: TColumn);
begin
  lbName.Caption := DBGrid1.DataSource.DataSet.FieldByName('Имя объекта')
    .AsString;
  lbIpAddr.Caption := DBGrid1.DataSource.DataSet.FieldByName('IP адрес')
    .AsString;
  // if connection then BitBtnConnect.Click;
  CloseTCPConnection
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
  try
    ADOConnection1.Open();
    ADODataSet1.Active := true;
  except
    on e: Exception do
    begin
      DBGrid1.Enabled := false;
      MessageDlg('Ошибка доступа к файлу mdb', mtError, [mbOk], 0);
    end;
  end;
  DBGrid1.DataSource.DataSet.First;
  lbName.Caption := DBGrid1.DataSource.DataSet.FieldByName('Имя объекта')
    .AsString;
  lbIpAddr.Caption := DBGrid1.DataSource.DataSet.FieldByName('IP адрес')
    .AsString;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if DBGrid1.EditorMode then
    ADODataSet1.UpdateBatch(arCurrent);
  CloseTCPConnection;
  CloseFile(f);
  CloseFile(ferr);
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  i: Integer;
  errFileName : string;
begin
  connection := false;
  for i := 1 to 8 do
    outputs_on[i] := false;

  with StringGridInputPorts do
  begin
    ColWidths[0] := 140;
    ColWidths[1] := 70;
    Cells[0, 0] := 'Величина';
    Cells[1, 0] := 'Значение';
    Cells[2, 0] := 'Максимум';
    Cells[0, 1] := 'Температура,°C';
    Cells[0, 2] := 'Внутренний ИОН, В';
    Cells[0, 3] := 'Напряжение батарейки,В';
    for i := 4 to RowCount do
    begin
      Cells[0, i] := 'Вход ' + IntToStr(i - 3);
      if (i > 4) and (i < 15) then
        Cells[2, i] := '0'
    end
  end;

  with StringGridOutputPorts do
  begin
    ColWidths[0] := 30;
    ColWidths[1] := 60;
    ColWidths[2] := 75;
    Cells[0, 0] := '№';
    Cells[1, 0] := 'Значение';
    Cells[2, 0] := 'Вкл/Выкл';
    for i := 1 to RowCount - 1 do
      Cells[0, i] := IntToStr(i);
  end;

  mmConnectionLog.Lines.Clear;
  rgModbusType.ItemIndex := 0;
  modbus := TModbus.Create;
  flag := false;
  key := false;
  iii := 0;

  outBitBtns[1] := BitBtn1;
  outBitBtns[2] := BitBtn2;
  outBitBtns[3] := BitBtn3;
  outBitBtns[4] := BitBtn4;
  outBitBtns[5] := BitBtn5;
  outBitBtns[6] := BitBtn6;
  outBitBtns[7] := BitBtn7;
  outBitBtns[8] := BitBtn8;

  AssignFile(f, 'log_all.txt');
  Rewrite(f);

  errFileName := 'log_errors.txt';
  if not FileExists(errFileName) then
    begin
      AssignFile(ferr, errFileName);
      Rewrite(ferr);
      CloseFile(ferr)
    end;
  AssignFile(ferr, errFileName);
  Append(ferr)
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  CloseTCPConnection
end;

procedure TForm1.SendBuffers3;
begin
  if key then
  begin
    if iii = 0 then
      SendBuffer(3, 512, 1);
    if iii = 1 then
      SendBuffer(3, 256, 38);
    if iii = 2 then
    begin
      iii := 0;
      key := false;
      TimerPortsQuery.Enabled := false;
      Exit
    end;
    inc(iii)
  end
  else
  begin
    if flag then
      SendBuffer(3, 512, 1)
    else
      SendBuffer(3, 256, 38);
    flag := not flag
  end;
end;

procedure TForm1.TabSheet2Enter(Sender: TObject);
begin
  CloseTCPConnection
end;

procedure TForm1.TimerPortsQueryTimer(Sender: TObject);
begin
  (* Вызов функции опроса *)
  SendBuffers3
end;

end.
