var
  s,word,best: string;
  i: integer;
begin
  readln(s);
  s:=s+' ';
  word:='';
  best:='';
  for i:=1 to Length(s) do
    if s[i]<>' ' then
      word:=word+s[i]
    else
    begin
      if Length(word)>Length(best) then
        best:=word;
      word:='';
    end;
  writeln(best);
end.