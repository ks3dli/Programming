uses GraphABC;
begin
  SetWindowSize(700, 450);
  SetPenColor(clBlack);

  { Синий зубец }
  SetBrushColor(clBlue);
  Polygon(Arr(Pnt(77, 105), Pnt(191, 407), Pnt(330, 407), Pnt(330, 321)));

  { Зелёный зубец }
  SetBrushColor(clLime);
  Polygon(Arr(Pnt(632, 105), Pnt(519, 407), Pnt(390, 407), Pnt(390, 317)));

  { Красный зубец (рисуется поверх синего и зелёного) }
  SetBrushColor(clRed);
  Polygon(Arr(Pnt(361, 85), Pnt(280, 407), Pnt(442, 407)));

  { Шарики на концах зубцов }
  SetBrushColor(clBlue);
  Circle(77, 105, 33);
  SetBrushColor(clRed);
  Circle(361, 57, 33);
  SetBrushColor(clLime);
  Circle(632, 105, 33);
end.
