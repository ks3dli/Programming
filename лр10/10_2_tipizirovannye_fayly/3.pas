const
  Data: array[1..8] of real = (1, 5, 2, 7, 3, 4, 2, 6);
var
  f: file of real;
  a, b, c, res: real;
  found: boolean;
  i: integer;
begin
  assign(f, 'reals4.dat');
  rewrite(f);
  for i := 1 to 8 do
    write(f, Data[i]);
  close(f);

  reset(f);
  found := false;
  res := 0;
  if filesize(f) >= 3 then
  begin
    read(f, a);
    read(f, b);
    while not eof(f) do
    begin
      read(f, c);
      if (b > a) and (b > c) then
      begin
        found := true;
        res := b;
      end;
      a := b;
      b := c;
    end;
  end;
  close(f);
  if found then
    writeln('Последний локальный максимум: ', res:0:1)
  else
    writeln('Локального максимума нет');
end.
