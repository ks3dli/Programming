const
  Data: array[1..6] of real = (4, 9.5, 1.5, 7, 3, 8.5);
var
  f, t: file of real;
  x, mn, mx: real;
  i, imn, imx: integer;
begin
  assign(f, 'reals5.dat');
  rewrite(f);
  for i := 1 to 6 do
    write(f, Data[i]);
  close(f);

  reset(f);
  read(f, mn);
  mx := mn;
  imn := 0;
  imx := 0;
  i := 0;
  while not eof(f) do
  begin
    read(f, x);
    i := i + 1;
    if x < mn then
    begin
      mn := x;
      imn := i;
    end;
    if x > mx then
    begin
      mx := x;
      imx := i;
    end;
  end;
  close(f);

  assign(t, 'temp.dat');
  reset(f);
  rewrite(t);
  i := 0;
  while not eof(f) do
  begin
    read(f, x);
    if i = imn then
      write(t, mx)
    else if i = imx then
      write(t, mn)
    else
      write(t, x);
    i := i + 1;
  end;
  close(f);
  close(t);
  erase(f);
  rename(t, 'reals5.dat');

  reset(f);
  while not eof(f) do
  begin
    read(f, x);
    write(x:0:1, ' ');
  end;
  writeln;
  close(f);
end.
