var
  s: string;
  i: integer;
begin
  readln(s);
  for i:=1 to Length(s) do
    if (s[i]>='A') and (s[i]<='Z') then
      s[i]:=Chr(Ord('A')+Ord('Z')-Ord(s[i]))
    else if (s[i]>='a') and (s[i]<='z') then
      s[i]:=Chr(Ord('a')+Ord('z')-Ord(s[i]));
  writeln(s);
end.