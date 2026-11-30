var
  s: string;
  a,b: char;
  i: integer;
begin
  readln(s);
  readln(a);
  readln(b);
  for i:=1 to Length(s) do
    if s[i]=a then
      s[i]:=b;
  writeln(s);
end.