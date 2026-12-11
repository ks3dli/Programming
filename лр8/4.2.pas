const N = 5;
type TArray = array[1..N] of integer;

{ Функция: MaxArray
  Назначение: находит максимальный элемент массива
  Формальные параметры:
    - a: TArray — const — массив, только для чтения
  Локальные переменные: i, mx
  Глобальные переменные: нет
  Возвращает: integer — максимальный элемент массива
}
function MaxArray(const a: TArray): integer;
var
  i, mx: integer; { локальные }
begin
  mx := a[1];
  for i := 2 to N do
    if a[i] > mx then
      mx := a[i];
  MaxArray := mx;
end;

var
  arr: TArray; { глобальная (в основной программе) }
  i: integer;  { глобальная (в основной программе) }
begin
  Randomize;
  for i := 1 to N do
  begin
    arr[i] := Random(50) + 1;
    write(arr[i], ' ');
  end;
  writeln;
  { Фактический параметр: arr — массив, соответствует формальному a (const) }
  writeln('Максимум: ', MaxArray(arr));
end.
