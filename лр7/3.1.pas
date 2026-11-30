var
  s: string;
  i,count: integer;
begin
  readln(s);
  count:=0;
  for i:=1 to Length(s) do
    if (s[i]<>' ') and ((i=1) or (s[i-1]=' ')) then
      count:=count+1;
  writeln(count,' слов');
end.