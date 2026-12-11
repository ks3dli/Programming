{ Функция: Sign
  Назначение: определяет знак числа
  Формальные параметры:
    - x: integer — по значению — проверяемое число
  Локальные переменные: нет
  Глобальные переменные: нет
  Возвращает: integer — -1 если x < 0; 0 если x = 0; 1 если x > 0
}
function Sign(x: integer): integer;
begin
  if x < 0 then
    Sign := -1
  else if x = 0 then
    Sign := 0
  else
    Sign := 1;
end;

begin
  { Фактические параметры: -8, 0, 5 — значения, соответствуют формальному x }
  writeln(Sign(-8));
  writeln(Sign(0));
  writeln(Sign(5));
end.
