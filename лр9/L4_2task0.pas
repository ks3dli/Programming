uses GraphABC;
begin
  { Квадрат }
  SetPenColor(clBlue);
  MoveTo(50, 50);
  LineTo(200, 50);
  LineTo(200, 200);
  LineTo(50, 200);
  LineTo(50, 50);

  { Равносторонний треугольник со стороной 150 }
  SetPenColor(clRed);
  MoveTo(350, 200);
  LineTo(500, 200);
  LineTo(425, 70);
  LineTo(350, 200);
end.
