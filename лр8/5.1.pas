var
  count: integer; { глобальная (в основной программе) }

{ Процедура: Increment
  Назначение: увеличивает глобальную переменную count на 1
  Формальные параметры: нет
  Локальные переменные: нет
  Глобальные переменные: count
  Изменяет: глобальную переменную count
}
procedure Increment;
begin
  count := count + 1;
end;

begin
  count := 0;
  Increment;
  Increment;
  writeln(count);
end.
