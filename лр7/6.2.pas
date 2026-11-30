var
  s,tail: string;
  i,at,p: integer;
begin
  readln(s);
  at:=0;
  for i:=1 to Length(s) do
    if s[i]='@' then
      at:=at+1;
  if (at=1) and (Pos(' ',s)=0) then
  begin
    p:=Pos('@',s);
    tail:=Copy(s,p+1,Length(s)-p);
    if Pos('.',tail)>0 then
      writeln('Корректный email')
    else
      writeln('Некорретный email');
  end
  else
    writeln('Некорректный email');
end.