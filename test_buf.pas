program test_buf;

{$mode objfpc}{$H+}

Uses sysutils, windows;

var a : array of byte;
    c : array [1..16] of Cardinal;

procedure print_buf(var buf : array of byte);
var s : String;
    i : integer;
begin
  s := '';
  for i := Low(buf) to High(buf) do
    s := s  + ' ' + IntToHex(buf[i], 2);
  writeln(s);
  writeln;
end;

procedure ParseInBuffer(var buf : array of byte);
var n, p1, p2, i : integer;
               x : byte;
begin
  print_buf(buf);
  for i := Low(buf) to High(buf) do
    if (buf[i]=$00) and (buf[i+1]=$03) then
      begin
        n := buf[i + 2];
        p1 := i + 3;
        break
      end;
  p2 := p1 + n;
  i := p1;
  while i < p2 do
    begin
      x := buf[i];
      buf[i] := buf[i+1];
      buf[i+1]:= x;
      i := i + 2
    end;
  print_buf(buf);
  i := p1;
  while i < p2 do
    begin
      buf[i - p1] := buf[i];
      inc(i)
    end;
  print_buf(buf);
  writeln;
  writeln('p1=',p1);
  writeln('n=',n);
  writeln;
  CopyMemory(@c, @buf, n);
  for i := low(c) to high(c) do
    writeln(c[i]);               
end;

(* main block *)
begin
  a:=[$00, $01, $00, $00, $00, $43, $00, $03, $40, $09, $C5, $00, $00, $09,
      $C6, $00, $00, $09, $C7, $00, $00, $09, $C8, $00, $00, $09, $C9, $00, $00,
      $09, $CA, $00, $00, $09, $CB, $00, $00, $09, $CC, $00, $00, $09, $CD, $00,
      $00, $09, $CE, $00, $00, $09, $CF, $00, $00, $09, $D0, $00, $00, $09, $D1,
      $00, $00, $09, $D2, $00, $00, $09, $D3, $00, $00, $09, $D4, $00, $00];
  ParseInBuffer(a);
  Writeln('  * * *');
  Readln
end.
