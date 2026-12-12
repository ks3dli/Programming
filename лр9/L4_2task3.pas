uses GraphABC;
var
  x: integer;
  s: Color;
begin
  x := 50;
  while x <= 290 do
  begin
    s:=rgb(Random(256), Random(256), Random(256));
    SetPenColor(s);
    SetBrushColor(s);
    Circle(x, 100, 10);
    x := x + 30;
  end;
end.
