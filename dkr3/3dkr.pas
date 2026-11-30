var
  a,b,S,d: real;
  n,k: integer;

function F(x: real): real;
var
  y: real;
begin
  y:=1 * x*x*x + 2 * x*x + (-5) * x + 10;
  F:=y;
end;

function Integral(a,b: real; n: integer): real;
var
  i: integer;
  h,S,x,y: real;
begin
  h:=(b - a)/n;
  S:=0;
  i:=1;
  while i<=n do
  begin
    x:=a+(i-1)*h;
    y:=F(x);
    S:=S+y;
    i:=i+1;
  end;
  S:=S*h;
  Integral:=S;
end;

function ErrorEstimate(a,b: real; n: integer): real;
var
  S1,S2,d: real;
begin
  S1:=Integral(a,b,n);
  S2:=Integral(a,b,2*n);
  d:=abs(S2-S1);
  ErrorEstimate:=d;
end;

procedure InputLimits(var a,b: real);
begin
  repeat
    write('Введите a и b: ');
    readln(a,b);
    if a>=b then
      writeln('Ошибка: нужно a < b');
  until a<b;
end;

procedure InputN(var n: integer);
begin
  repeat
    write('Введите n: ');
    readln(n);
    if n<=0 then
      writeln('Ошибка: нужно n > 0');
  until n>0;
end;

begin
  a:=0;
  b:=2;
  n:=100;
  repeat
    writeln;
    writeln('1 - ввод пределов a, b');
    writeln('2 - ввод числа разбиений n');
    writeln('3 - вычисление площади S');
    writeln('4 - оценка погрешности d');
    writeln('0 - выход');
    write('Выберите пункт меню: ');
    readln(k);
    case k of
      1: InputLimits(a,b);
      2: InputN(n);
      3: begin
           S:=Integral(a,b,n);
           writeln('Площадь S = ', S:0:6);
         end;
      4: begin
           d:=ErrorEstimate(a,b,n);
           writeln('Погрешность d = ', d:0:6);
         end;
      0: ;
    else
      writeln('Неверный пункт');
    end;
  until k=0;
end.