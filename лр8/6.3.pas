{ Функция: IsEven
  Назначение: проверяет, что число чётное
  Формальные параметры:
    - n: integer — по значению — проверяемое число
  Локальные переменные: нет
  Глобальные переменные: нет
  Возвращает: boolean — True, если n чётное, иначе False
}
function IsEven(n: integer): boolean;
begin
  IsEven := (n mod 2 = 0);
end;

{ Функция: IsPositive
  Назначение: проверяет, что целое число положительное
  Формальные параметры:
    - n: integer — по значению — проверяемое число
  Локальные переменные: нет
  Глобальные переменные: нет
  Возвращает: boolean — True, если n > 0, иначе False
}
function IsPositive(n: integer): boolean;
begin
  IsPositive := n > 0;
end;

{ Функция: SumDigits
  Назначение: вычисляет сумму цифр числа
  Формальные параметры:
    - n: integer — по значению — число
  Локальные переменные: t, s
  Глобальные переменные: нет
  Возвращает: integer — сумму цифр числа n
}
function SumDigits(n: integer): integer;
var
  t, s: integer; { локальные }
begin
  t := Abs(n);
  s := 0;
  while t > 0 do
  begin
    s := s + t mod 10;
    t := t div 10;
  end;
  SumDigits := s;
end;

const
  Seq: array[1..5] of integer = (12, -7, 0, 305, -48);
var
  k, num: integer; { глобальные (в основной программе) }
begin
  for k := 1 to 5 do
  begin
    num := Seq[k];
    write(num, ': ');
    { Фактический параметр: num — переменная, соответствует формальному n }
    if IsEven(num) then write('чётное, ') else write('нечётное, ');
    if IsPositive(num) then write('положительное, ') else write('не положительное, ');
    writeln('сумма цифр = ', SumDigits(num));
  end;
end.
