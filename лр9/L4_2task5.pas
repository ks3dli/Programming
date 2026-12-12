uses GraphABC;
var
  i: integer;
begin
  SetWindowSize(460, 350);
  for i := 0 to 7 do
  begin
    SetBrushColor(rgb(Random(256), Random(256), Random(256)));
    Circle(40 + 50 * i, 40 + 33 * i, 9 + 8 * i);
  end;
end.
