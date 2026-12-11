{ Процедура: IncrementVar
  Назначение: увеличивает переданный счётчик на 1
  Формальные параметры:
    - c: integer — var — счётчик
  Локальные переменные: нет
  Глобальные переменные: нет
  Изменяет: c (через var)
}
procedure IncrementVar(var c: integer);
begin
  c := c + 1;
end;

begin
  var count := 0; { переменная основной программы, глобальной не является }
  { Фактический параметр: count — переменная, соответствует формальному c (var) }
  IncrementVar(count);
  IncrementVar(count);
  writeln(count);
end.
