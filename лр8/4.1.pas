const N = 5;
type TArray = array[1..N] of integer;

{ Процедура: FillRandom
  Назначение: заполняет массив случайными числами от 1 до 50
  Формальные параметры:
    - a: TArray — var — заполняемый массив
  Локальные переменные: i
  Глобальные переменные: нет
  Изменяет: a (через var)
}
procedure FillRandom(var a: TArray);
var
  i: integer; { локальная }
begin
  for i := 1 to N do
    a[i] := Random(50) + 1;
end;

{ Процедура: PrintArray
  Назначение: выводит элементы массива в одну строку
  Формальные параметры:
    - a: TArray — const — массив, только для чтения
  Локальные переменные: i
  Глобальные переменные: нет
  Изменяет: ничего (только выводит на экран)
}
procedure PrintArray(const a: TArray);
var
  i: integer; { локальная }
begin
  for i := 1 to N do
    write(a[i], ' ');
  writeln;
end;

{ Функция: SumArray
  Назначение: вычисляет сумму элементов массива
  Формальные параметры:
    - a: TArray — const — массив, только для чтения
  Локальные переменные: i, sum
  Глобальные переменные: нет
  Возвращает: integer — сумму элементов
}
function SumArray(const a: TArray): integer;
var
  i, sum: integer; { локальные }
begin
  sum := 0;
  for i := 1 to N do
    sum := sum + a[i];
  SumArray := sum;
end;

var
  arr: TArray; { глобальная (в основной программе) }
begin
  Randomize;
  { Фактический параметр: arr — массив, соответствует формальному a (var) }
  FillRandom(arr);
  { Фактический параметр: arr — массив, соответствует формальному a (const) }
  PrintArray(arr);
  { Фактический параметр: arr — массив, соответствует формальному a (const) }
  writeln('Сумма: ', SumArray(arr));
end.
