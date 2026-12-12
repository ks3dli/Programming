uses GraphABC;
begin
  SetWindowSize(700, 350);
  SetPenColor(clBlack);

  { Синий треугольник (верхний) }
  SetBrushColor(clBlue);
  Polygon(Arr(Pnt(160, 145), Pnt(355, 38), Pnt(548, 145)));

  { Зелёный треугольник (нижний) }
  SetBrushColor(clLime);
  Polygon(Arr(Pnt(160, 145), Pnt(355, 251), Pnt(548, 145)));

  { Красный круг слева }
  SetBrushColor(clRed);
  Circle(102, 150, 58);

  { Жёлтый круг справа }
  SetBrushColor(clYellow);
  Circle(607, 146, 58);
end.
