var
  f: text;
  s: string;
begin
  write('Строка S: ');
  readln(s);
  assign(f, 'append_end.txt');
  append(f);
  writeln(f, s);
  close(f);
end.
