var
  s: string;
  p: integer;
begin
  readln(s);
  p:=Pos(' ',s);
  while p>0 do
  begin
    Delete(s,p,1);
    p:=Pos(' ',s);
  end;
  writeln(s);
end.