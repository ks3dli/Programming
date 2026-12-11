{ Функция: IsPrime
  Назначение: проверяет, что число простое
  Формальные параметры:
    - n: integer — по значению — проверяемое число
  Локальные переменные: i, res
  Глобальные переменные: нет
  Возвращает: boolean — True, если n простое, иначе False
}
function IsPrime(n: integer): boolean;
var
  i: integer;   { локальная }
  res: boolean; { локальная }
begin
  if n < 2 then
    res := false
  else
  begin
    res := true;
    i := 2;
    while (i * i <= n) and res do
    begin
      if n mod i = 0 then
        res := false;
      i := i + 1;
    end;
  end;
  IsPrime := res;
end;

begin
  { Фактический параметр: 17 — значение, соответствует формальному n }
  writeln(IsPrime(17));
  { Фактический параметр: 15 — значение, соответствует формальному n }
  writeln(IsPrime(15));
end.
