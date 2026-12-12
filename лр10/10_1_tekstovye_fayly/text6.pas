var
  f, t: text;
  line: string;
begin
  assign(f, 'no_empty.txt');
  assign(t, 'temp.txt');
  reset(f);
  rewrite(t);
  while not eof(f) do
  begin
    readln(f, line);
    if line <> '' then
      writeln(t, line);
  end;
  close(f);
  close(t);
  erase(f);
  rename(t, 'no_empty.txt');
end.
