procedure SortStr(var s: string);
var
  i,j: integer;
  tmp: char;
begin
  for i:=1 to Length(s)-1 do
    for j:=1 to Length(s)-i do
      if s[j]>s[j+1] then
      begin
        tmp:=s[j];
        s[j]:=s[j+1];
        s[j+1]:=tmp;
      end;
end;

var
  s1,s2: string;
  i: integer;
begin
  readln(s1);
  readln(s2);
  for i:=1 to Length(s1) do s1[i]:=LowerCase(s1[i]);
  for i:=1 to Length(s2) do s2[i]:=LowerCase(s2[i]);
  SortStr(s1);
  SortStr(s2);
  if s1=s2 then
    writeln('Анаграммы')
  else
    writeln('Не анаграммы');
end.