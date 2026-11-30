var
  s1,s2: string;
begin
  readln(s1);
  readln(s2);
  if s1=s2 then
    writeln('Равны')
  else
  begin
    writeln('Не равны');
    if s1<s2 then
      writeln(s1,'<',s2)
    else
      writeln(s2,'<',s1);
  end;
end.