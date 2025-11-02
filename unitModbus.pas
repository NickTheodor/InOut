unit unitModbus;

interface

uses Dialogs, SysUtils;

type

  T_MBAP_Header = record
    Transaction_ID : Word;
    Protocol_ID : Word;
    Length : Word;
    Unit_ID : Byte
  end;

  TModbusType = (TCP,RTU,ASCII);

  TModbus = class
    public
      constructor Create;
      procedure SetModbusType(mb_type : TModbusType);
      procedure SetUnitId(uid : byte);
      procedure CreateMBfuncBuffer(fc : byte; start_addr, number : word);
      function GetOutBuffer : pointer;
      function GetOutBufferLength : integer;
      function PrintOutBuf : string;
      procedure SetRegValues(n : word; var values : array of word);
    private
      outbuf : array [1..2048] of byte;
      outbuf_pos : word;
      MBAP_Header : T_MBAP_Header;
      modbus_type : TModbusType;
      reg_values : array of Word;
      function CRC16(P: Pointer; L: Integer): Word;
      procedure FillMBAPHeader;
      procedure SetMBAPHeaderLength(len : Word);
  end;

implementation

constructor TModbus.Create;
var i : integer;
begin
  for i:=1 to Length(outbuf) do
      outbuf[i]:=0;
  MBAP_Header.Transaction_ID := 0;
  MBAP_Header.Protocol_ID := 0;
  MBAP_Header.Length := 0;
  MBAP_Header.Unit_ID := 1;
end;

procedure TModbus.SetModbusType(mb_type : TModbusType);
begin
  modbus_type := mb_type;
end;

procedure TModbus.SetUnitId(uid : byte);
begin
  MBAP_Header.Unit_ID := uid
end;

procedure TModbus.SetMBAPHeaderLength(len : Word);
begin
  MBAP_Header.Length := len;
  outbuf[5]:= Hi(len);
  outbuf[6]:= Lo(len)
end;

procedure TModbus.FillMBAPHeader;
begin
  outbuf_pos := 0;
  case modbus_type of
    TCP:
      begin
        inc(MBAP_Header.Transaction_ID);
        outbuf[1]:= Hi(MBAP_Header.Transaction_ID);
        outbuf[2]:= Lo(MBAP_Header.Transaction_ID);
        outbuf[3]:= Hi(MBAP_Header.Protocol_ID);
        outbuf[4]:= Lo(MBAP_Header.Protocol_ID);
        // 5 и 6 байты - это Lenght. Будет посчитана после завершения
        // заполнения буфера. Временно заполняем нулями:
        outbuf[5]:= 0;  outbuf[6]:= 0;
        outbuf[7]:= MBAP_Header.Unit_ID;
        outbuf_pos := 7;
      end;
    RTU:
      begin
        inc(outbuf_pos);
        outbuf[outbuf_pos]:= MBAP_Header.Unit_ID;
      end;
    ASCII: MessageDlg('Modbus ASCII ещё не реализован', mtError, [mbOk], 0)
  end;
end;

function TModbus.CRC16(P: Pointer; L: Integer): Word;
var I,J: Integer;
begin
  Result:=$FFFF;
  for I:=1 to L do begin
    Result:=Result xor Byte(P^);
    for J:=1 to 8 do
      if (Result and 1)=1 then Result:=(Result shr 1) xor $A001
                          else Result:=Result shr 1;
    Inc(Integer(P)) ;
  end;
end;

(* Формирование буфера для modbus функций 03, 06 и 16 *)
procedure TModbus.CreateMBfuncBuffer(fc : byte; start_addr, number : word);
var crc, i : Word;
begin
  FillMBAPHeader;
  inc(outbuf_pos); outbuf[outbuf_pos]:=fc;
  inc(outbuf_pos); outbuf[outbuf_pos]:= Hi(start_addr);
  inc(outbuf_pos); outbuf[outbuf_pos]:= Lo(start_addr);
  inc(outbuf_pos); outbuf[outbuf_pos]:= Hi(number);
  inc(outbuf_pos); outbuf[outbuf_pos]:= Lo(number);
  if fc = 16 then
    begin
      inc(outbuf_pos); outbuf[outbuf_pos]:= number * 2;
      for i := Low(reg_values) to High(reg_values) do
        begin
          inc(outbuf_pos); outbuf[outbuf_pos]:= Hi(reg_values[i]);
          inc(outbuf_pos); outbuf[outbuf_pos]:= Lo(reg_values[i]);
        end
    end;
  case modbus_type of
    TCP: SetMBAPHeaderLength(outbuf_pos-6);
    RTU:
      begin
        crc := CRC16(@outbuf[1], outbuf_pos);
        inc(outbuf_pos); outbuf[outbuf_pos]:= Lo(crc);
        inc(outbuf_pos); outbuf[outbuf_pos]:= Hi(crc);
      end
  end
end;

function TModbus.GetOutBuffer : pointer;
begin
  Result:=@outbuf[1]
end;

function TModbus.GetOutBufferLength : integer;
begin
  Result:= outbuf_pos
end;

function TModbus.PrintOutBuf : string;
var i : integer;
begin
  Result:='';
  for i:=1 to outbuf_pos do
    Result := Result + ' ' + IntToHex(outbuf[i],2)
end;

procedure TModbus.SetRegValues(n: Word; var values: array of Word);
var i : integer;
begin
  //try
    SetLength(reg_values, n);
    for i := Low(values) to High(values) do reg_values[i] := values[i]
  (*
  except
    on  EAccessViolation do
        ShowMessage('TModbus.SetRegValues: Access Violation' +
          IntToStr(Low(values)) + ':' + IntToStr(High(values)))
    else
      ShowMessage('TModbus.SetRegValues: неясная ошибка. n=' + IntToStr(n))
  end *)
end;

end.
