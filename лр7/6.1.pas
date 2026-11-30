var
  s: string;
  i,l,cnt,bestCnt: integer;
  best: char;
begin
  readln(s);
  bestCnt:=0;
  for i:=1 to Length(s) do
  begin
    cnt:=0;
    for j:=1 to Length(s) do
      if s[j]=s[i] then
        cnt:=cnt+1;
    if cnt>bestCnt then
    begin
      bestCnt:=cnt;
      best:=s[i];
    end;
  end;
  if bestCnt>0 then
    writeln('Символ ',best,' встречается ',bestCnt,' раз(а)');
end.