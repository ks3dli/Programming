var
  s: string;
  k,i: integer;
begin
  readln(s);
  readln(k);
  k:=((k mod 26) + 26) mod 26;
  for i:=1 to Length(s) do
    if (s[i]>='A') and (s[i]<='Z') then
      s[i]:=Chr(Ord('A')+(Ord(s[i])-Ord('A')+k) mod 26)
    else if (s[i]>='a') and (s[i]<='z') then
      s[i]:=Chr(Ord('a')+(Ord(s[i])-Ord('a')+k) mod 26);
    writeln(s);
end.