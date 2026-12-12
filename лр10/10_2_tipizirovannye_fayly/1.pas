const
  Data: array[1..7] of real = (1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5);
var
  f, odd, even: file of real;
  x: real;
  i: integer;
begin
  assign(f, 'reals2.dat');
  rewrite(f);
  for i := 1 to 7 do
    write(f, Data[i]);
  close(f);

  assign(odd, 'odd.dat');
  assign(even, 'even.dat');
  reset(f);
  rewrite(odd);
  rewrite(even);
  i := 0;
  while not eof(f) do
  begin
    read(f, x);
    i := i + 1;
    if i mod 2 = 1 then
      write(odd, x)
    else
      write(even, x);
  end;
  close(f);
  close(odd);
  close(even);

  write('Нечётные номера: ');
  reset(odd);
  while not eof(odd) do
  begin
    read(odd, x);
    write(x:0:1, ' ');
  end;
  writeln;
  close(odd);
  write('Чётные номера: ');
  reset(even);
  while not eof(even) do
  begin
    read(even, x);
    write(x:0:1, ' ');
  end;
  writeln;
  close(even);
end.
