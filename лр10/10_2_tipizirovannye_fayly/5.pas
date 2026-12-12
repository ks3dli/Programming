const
  Text = 'pascal file string1';
var
  f, t: file of char;
  c: char;
  i, pos, last: integer;
begin
  assign(f, 'chars4.dat');
  rewrite(f);
  for i := 1 to length(Text) do
  begin
    c := Text[i];
    write(f, c);
  end;
  close(f);

  reset(f);
  pos := 0;
  last := -1;
  while not eof(f) do
  begin
    read(f, c);
    if c = ' ' then
      last := pos;
    pos := pos + 1;
  end;
  close(f);

  assign(t, 'temp.dat');
  reset(f);
  rewrite(t);
  pos := 0;
  while (not eof(f)) and (pos <> last) do
  begin
    read(f, c);
    write(t, c);
    pos := pos + 1;
  end;
  close(f);
  close(t);
  erase(f);
  rename(t, 'chars4.dat');

  reset(f);
  while not eof(f) do
  begin
    read(f, c);
    write(c);
  end;
  writeln;
  close(f);
end.
