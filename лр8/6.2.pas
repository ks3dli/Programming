{ Функция: Power
  Назначение: возводит число в целую степень без встроенной функции
  Формальные параметры:
    - base: real — по значению — основание
    - n: integer — по значению — показатель степени
  Локальные переменные: i, res
  Глобальные переменные: нет
  Возвращает: real — base в степени n
}
function Power(base: real; n: integer): real;
var
  i: integer; { локальная }
  res: real;  { локальная }
begin
  res := 1;
  for i := 1 to Abs(n) do
    res := res * base;
  if n < 0 then
    Power := 1 / res
  else
    Power := res;
end;

begin
  { Фактические параметры: 2, 10 — значения, соответствуют формальным base, n }
  writeln(Power(2, 10):0:0);
end.
