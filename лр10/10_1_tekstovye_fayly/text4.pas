var
  f, t: text;
  line: string;
  k, i: integer;
  found: boolean;
begin
  write('K = ');
  readln(k);
  assign(f, 'insert_empty.txt');
  assign(t, 'temp.txt');
  reset(f);
  rewrite(t);
  i := 0;
  found := false;
  while not eof(f) do
  begin
    readln(f, line);
    i := i + 1;
    if i = k then
    begin
      writeln(t);
      found := true;
    end;
    writeln(t, line);
  end;
  close(f);
  close(t);
  if found then
  begin
    erase(f);
    rename(t, 'insert_empty.txt');
  end
  else
    erase(t);
end.
