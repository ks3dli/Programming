uses GraphABC;
var
  r: integer;
begin
  SetBrushStyle(bsClear);   { без заливки, чтобы внутренние круги были видны }
  r := 10;
  while r <= 200 do
  begin
    SetPenColor(rgb(Random(256), Random(256), Random(256)));
    Circle(320, 240, r);
    r := r + 10;
  end;
end.
