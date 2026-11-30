var
  s,res: string;
  i: integer;
begin
  readln(s);
  res:='';
  for i:=1 to Length(s) do
    if Pos(s[i],res)=0 then
      res:=res+s[i];
  writeln(res);
end.