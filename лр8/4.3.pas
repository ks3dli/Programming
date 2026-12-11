const N = 5;
type TArray = array[1..N] of integer;

{ Функция: CountEven
  Назначение: считает количество чётных элементов массива
  Формальные параметры:
    - a: TArray — const — массив, только для чтения
  Локальные переменные: i, cnt
  Глобальные переменные: нет
  Возвращает: integer — количество чётных элементов
}
function CountEven(const a: TArray): integer;
var
  i, cnt: integer; { локальные }
begin
  cnt := 0;
  for i := 1 to N do
    if a[i] mod 2 = 0 then
      cnt := cnt + 1;
  CountEven := cnt;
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
  writeln('Чётных элементов: ', CountEven(arr));
end.
