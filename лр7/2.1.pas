const
  Vowels     = 'aeiouAEIOUаеёиоуыэюяАЕЁИОУЫЭЮЯ';
  Consonants = 'bcdfghjklmnpqrstvwxyzBCDFGHJKLMNPQRSTVWXYZ' +
               'бвгджзйклмнпрстфхцчшщБВГДЖЗЙКЛМНПРСТФХЦЧШЩ';
var
  s: string;
  i,v,c,d,sp: integer;
begin
  readln(s);
  v:=0;
  c:=0;
  d:=0;
  sp:=0;
  for i:=1 to Length(s) do
  begin
    if Pos(s[i], Vowels)>0 then
      v:=v+1
    else if Pos(s[i], Consonants)>0 then
      c:=c+1
    else if (s[i]>='0') and (s[i]<='9') then
      d:=d+1
    else if s[i]=' ' then
      sp:=sp+1;
  end;
  writeln('Гласных: ', v);
  writeln('Согласных: ', c);
  writeln('Цифр: ', d);
  writeln('Пробелов: ', sp);
end.