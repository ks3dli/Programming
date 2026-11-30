var
   s: string;
   i: integer;
begin
  readln(s);
  writeln('Длинна: ', Length(s));
  if Length(s)>0 then
  begin
    writeln('Первый: ', s[1]);
    writeln('Последний: ', s[Length(s)]);
  end;
  for i:=1 to Length(s) do
    s[i]:=UpCase(s[i]);
  writeln('Верхний регистр: ', s);
end.