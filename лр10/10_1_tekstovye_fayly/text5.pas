var
  f: text;
  x, mx, mn: integer;
begin
  assign(f, 'input.txt');
  reset(f);
  readln(f, x);
  mx := x;
  mn := x;
  while not seekeof(f) do
  begin
    readln(f, x);
    if x > mx then mx := x;
    if x < mn then mn := x;
  end;
  close(f);
  assign(f, 'output.txt');
  rewrite(f);
  writeln(f, 'Максимум: ', mx);
  writeln(f, 'Минимум: ', mn);
  close(f);
end.
