var
  f: text;
  n, p, sum: int64;

function IsPrime(x: int64): boolean;
var
  d: int64;
begin
  IsPrime := x >= 2;
  d := 2;
  while d * d <= x do
  begin
    if x mod d = 0 then
      IsPrime := false;
    d := d + 1;
  end;
end;

begin
  assign(f, 'z3.in');
  reset(f);
  readln(f, n);
  close(f);
  sum := 0;
  p := 2;
  while p * p * p * p <= n do
  begin
    if IsPrime(p) then
      sum := sum + p * p * p * p;
    p := p + 1;
  end;
  assign(f, 'z3.out');
  rewrite(f);
  writeln(f, sum);
  close(f);
end.
