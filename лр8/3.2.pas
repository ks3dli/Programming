{ Процедура: MinMax
  Назначение: находит минимум и максимум из трёх чисел
  Формальные параметры:
    - a: integer — по значению — первое число
    - b: integer — по значению — второе число
    - c: integer — по значению — третье число
    - mn: integer — var — минимум (min)
    - mx: integer — var — максимум (max)
  Локальные переменные: нет
  Глобальные переменные: нет
  Изменяет: mn, mx (через var)
}
procedure MinMax(a, b, c: integer; var mn, mx: integer);
begin
  mn := a;
  mx := a;
  if b < mn then mn := b;
  if c < mn then mn := c;
  if b > mx then mx := b;
  if c > mx then mx := c;
end;

var
  x, y, z: integer; { глобальные (в основной программе) }
  lo, hi: integer;  { глобальные (в основной программе) }
begin
  x := 9;
  y := -4;
  z := 6;
  { Фактические параметры: x, y, z — значения для a, b, c;
    lo, hi — переменные, соответствуют формальным mn, mx (var) }
  MinMax(x, y, z, lo, hi);
  writeln('Минимум: ', lo);
  writeln('Максимум: ', hi);
end.
