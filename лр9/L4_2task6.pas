uses GraphABC;
const
  Size = 50;     { размер клетки }
  X0 = 50;       { отступ доски слева }
  Y0 = 50;       { отступ доски сверху }
var
  i, j: integer;
begin
  SetWindowSize(500, 500);
  SetPenColor(clBlack);
  for i := 0 to 7 do
    for j := 0 to 7 do
    begin
      if (i + j) mod 2 = 0 then
        SetBrushColor(clWhite)
      else
        SetBrushColor(clBlack);
      Rectangle(X0 + j * Size, Y0 + i * Size,
                X0 + (j + 1) * Size, Y0 + (i + 1) * Size);
    end;
end.
