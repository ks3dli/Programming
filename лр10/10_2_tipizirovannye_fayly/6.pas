type
  TStr = string[100];
var
  f, g: file of TStr;
  s: TStr;
  n, i, maxLen: integer;
begin
  write('Сколько строк? ');
  readln(n);
  assign(f, 'strings2.dat');
  rewrite(f);
  writeln('Введите строки исходного файла:');
  for i := 1 to n do
  begin
    readln(s);
    write(f, s);
  end;
  close(f);

  reset(f);
  read(f, s);
  maxLen := length(s);
  while not eof(f) do
  begin
    read(f, s);
    if length(s) > maxLen then
      maxLen := length(s);
  end;

  assign(g, 'result2.dat');
  rewrite(g);
  for i := filesize(f) - 1 downto 0 do
  begin
    seek(f, i);
    read(f, s);
    if length(s) = maxLen then
      write(g, s);
  end;
  close(f);
  close(g);

  writeln('результирующий файл:');
  reset(g);
  while not eof(g) do
  begin
    read(g, s);
    writeln(s);
  end;
  close(g);
end.
