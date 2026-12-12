const
  Text = 'abcdefgh';
var
  f: file of char;
  c: char;
  i: integer;
begin
  assign(f, 'seek2.dat');
  rewrite(f);
  for i := 1 to length(Text) do
  begin
    c := Text[i];
    write(f, c);
  end;
  close(f);

  reset(f);
  c := '!';
  for i := 1 to filesize(f) div 2 do
  begin
    seek(f, 2 * i - 1);
    write(f, c);
  end;
  close(f);

  reset(f);
  while not eof(f) do
  begin
    read(f, c);
    write(c);
  end;
  writeln;
  close(f);
end.
