var
  s: string;
  k: integer;
begin
  readln(s);
  readln(k);
  if (k>=1) and (k<=Length(s)) then
  begin
    writeln('Символ: ',s[k]);
    writeln('Подстрока: ',Copy(s,k,3));
  end
  else
    writeln('Индекс некорректен');
end.