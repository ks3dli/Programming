const
  Data: array[1..7] of real = (1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5);
var
  f: file of real;
  x, sum: real;
  i: integer;
begin
  assign(f, 'reals3.dat');
  rewrite(f);
  for i := 1 to 7 do
    write(f, Data[i]);
  close(f);

  reset(f);
  sum := 0;
  i := 0;
  while not eof(f) do
  begin
    read(f, x);
    i := i + 1;
    if i mod 2 = 0 then
      sum := sum + x;
  end;
  close(f);
  writeln('Сумма элементов с чётными номерами: ', sum:0:1);
end.
