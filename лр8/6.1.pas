{ Функция: Factorial
  Назначение: вычисляет факториал числа
  Формальные параметры:
    - n: integer — по значению — число (n >= 0)
  Локальные переменные: i, res
  Глобальные переменные: нет
  Возвращает: int64 — факториал числа n
}
function Factorial(n: integer): int64;
var
  i: integer; { локальная }
  res: int64; { локальная }
begin
  res := 1;
  for i := 2 to n do
    res := res * i;
  Factorial := res;
end;

begin
  { Фактический параметр: 5 — значение, соответствует формальному n }
  writeln(Factorial(5));
end.
