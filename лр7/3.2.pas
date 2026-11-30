var
  s,word: string;
  i: integer;
begin
  readln(s);
  word:='';
  for i:=1 to Length(s) do
    if s[i]<>' ' then
      word:=word+s[i]
    else
    begin
      if word<>'' then
        writeln(word);
      word:='';
    end;
  if word<>'' then
    writeln(word);
end.