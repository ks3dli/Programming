var
  s,t: string;
  i: integer;
  isPal: boolean;
begin
  readln(s);
  t:='';
  for i:=1 to Length(s) do
    if s[i]<>' ' then
      t:=t+LowerCase(s[i]);
    isPal:=true;
    for i:=1 to Length(t) div 2 do
      if t[i]<>t[Length(t)-i+1] then
      begin
        isPal:=false;
        break;
      end;
    if isPal then
      writeln('Палиндром')
    else
      writeln('Не палиндром');
end.