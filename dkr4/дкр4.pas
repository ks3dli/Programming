uses GraphABC;

const
  WinW = 800;
  WinH = 600;
  X0 = 90;
  XR = 770;
  YT = 150;
  Y0 = 550;

var
  a, b, S, d: real;
  n, k: integer;

function F(x: real): real;
var
  y: real;
begin
  y := 1 * x*x*x + 2 * x*x + (-5) * x + 10;
  F := y;
end;

function Integral(a, b: real; n: integer): real;
var
  i: integer;
  h, S, x, y: real;
begin
  h := (b - a) / n;
  S := 0;
  i := 1;
  while i <= n do
  begin
    x := a + (i - 1) * h;
    y := F(x);
    S := S + y;
    i := i + 1;
  end;
  S := S * h;
  Integral := S;
end;

function ErrorEstimate(a, b: real; n: integer): real;
var
  S1, S2, d: real;
begin
  S1 := Integral(a, b, n);
  S2 := Integral(a, b, 2 * n);
  d := abs(S2 - S1);
  ErrorEstimate := d;
end;

procedure InputLimits(var a, b: real);
begin
  repeat
    write('Введите a и b: ');
    readln(a, b);
    if a >= b then
      writeln('Ошибка: нужно a < b');
  until a < b;
end;

procedure InputN(var n: integer);
begin
  repeat
    write('Введите n: ');
    readln(n);
    if n <= 0 then
      writeln('Ошибка: нужно n > 0');
  until n > 0;
end;

function Num(x: real; p: integer): string;
var
  s: string;
begin
  Str(x:0:p, s);
  Num := s;
end;

procedure DrawAxes(a, b, ymin, ymax, kx, ky: real);
var
  i, ys, xs, px, py: integer;
  v, xo: real;
  t: string;
begin
  ys := Round(Y0 + ymin * ky);
  if (a <= 0) and (b >= 0) then
    xo := 0
  else
    xo := a;
  xs := Round(X0 + (xo - a) * kx);
  SetPenColor(clBlack);
  Line(X0, ys, XR, ys);
  Line(xs, YT, xs, Y0);
  TextOut(XR + 8, ys - 8, 'x');
  TextOut(xs - 4, YT - 20, 'y');
  i := 0;
  while i <= 4 do
  begin
    v := a + i * (b - a) / 4;
    px := Round(X0 + (v - a) * kx);
    Line(px, ys - 3, px, ys + 3);
    t := Num(v, 2);
    TextOut(px - 15, ys + 8, t);
    i := i + 1;
  end;
  i := 0;
  while i <= 4 do
  begin
    v := ymin + i * (ymax - ymin) / 4;
    py := Round(Y0 - (v - ymin) * ky);
    Line(xs - 3, py, xs + 3, py);
    t := Num(v, 2);
    TextOut(xs - 45, py - 8, t);
    i := i + 1;
  end;
end;

procedure DrawCurve(a, b, ymin, kx, ky: real);
var
  px, py, qx, qy: integer;
  x, y: real;
begin
  SetPenColor(clBlue);
  qx := X0;
  y := F(a);
  qy := Round(Y0 - (y - ymin) * ky);
  px := X0 + 1;
  while px <= XR do
  begin
    x := a + (px - X0) / kx;
    y := F(x);
    py := Round(Y0 - (y - ymin) * ky);
    Line(qx, qy, px, py);
    qx := px;
    qy := py;
    px := px + 1;
  end;
end;

procedure Hatch(a, b, ymin, kx, ky: real);
var
  px, py, ys: integer;
  x, y: real;
begin
  SetPenColor(clRed);
  ys := Round(Y0 + ymin * ky);
  px := X0;
  while px <= XR do
  begin
    x := a + (px - X0) / kx;
    y := F(x);
    py := Round(Y0 - (y - ymin) * ky);
    Line(px, ys, px, py);
    px := px + 5;
  end;
end;

procedure Rects(a, b: real; n: integer; ymin, kx, ky: real);
var
  i, ys, py, x1, x2: integer;
  h, x, y: real;
begin
  SetPenColor(clGreen);
  h := (b - a) / n;
  ys := Round(Y0 + ymin * ky);
  i := 1;
  while i <= n do
  begin
    x := a + (i - 1) * h;
    y := F(x);
    py := Round(Y0 - (y - ymin) * ky);
    x1 := Round(X0 + (i - 1) * h * kx);
    x2 := Round(X0 + i * h * kx);
    Rectangle(x1, py, x2, ys);
    i := i + 1;
  end;
end;

procedure ShowInfo(a, b: real; n: integer);
var
  s, d: real;
  t1, t2: string;
begin
  s := Integral(a, b, n);
  d := ErrorEstimate(a, b, n);
  TextOut(10, 10, 'Фамилия: Рожнева   Вариант: 11   Лабораторная работа №4');
  TextOut(10, 30, 'Кривая: y = x^3 + 2x^2 - 5x + 10 и ось OX');
  TextOut(10, 50, 'Метод левых прямоугольников');
  t1 := 'a = ' + Num(a, 2) + ', b = ' + Num(b, 2) + ', n = ' + Num(n, 0);
  TextOut(10, 70, t1);
  t2 := 'S = ' + Num(s, 4) + ', d = ' + Num(d, 4);
  TextOut(10, 90, t2);
end;

procedure Visualize(a, b: real; n, mode: integer);
var
  i: integer;
  x, y, ymin, ymax, kx, ky: real;
begin
  SetWindowSize(WinW, WinH);
  ClearWindow;
  SetBrushStyle(bsClear);
  LockDrawing;
  ymin := 0;
  ymax := 0;
  i := 0;
  while i <= 200 do
  begin
    x := a + i * (b - a) / 200;
    y := F(x);
    if y < ymin then
      ymin := y;
    if y > ymax then
      ymax := y;
    i := i + 1;
  end;
  kx := (XR - X0) / (b - a);
  ky := (Y0 - YT) / (ymax - ymin);
  DrawAxes(a, b, ymin, ymax, kx, ky);
  DrawCurve(a, b, ymin, kx, ky);
  if mode = 1 then
    Hatch(a, b, ymin, kx, ky)
  else
    Rects(a, b, n, ymin, kx, ky);
  ShowInfo(a, b, n);
  Redraw;
end;

begin
  a := 0;
  b := 2;
  n := 100;
  repeat
    writeln;
    writeln('1 - ввод пределов a, b');
    writeln('2 - ввод числа разбиений n');
    writeln('3 - вычисление площади S');
    writeln('4 - оценка погрешности d');
    writeln('5 - график со штриховкой площади');
    writeln('6 - график с прямоугольниками метода');
    writeln('0 - выход');
    write('Выберите пункт меню: ');
    readln(k);
    case k of
      1: InputLimits(a, b);
      2: InputN(n);
      3: begin
           S := Integral(a, b, n);
           writeln('Площадь S = ', S:0:6);
         end;
      4: begin
           d := ErrorEstimate(a, b, n);
           writeln('Погрешность d = ', d:0:6);
         end;
      5: Visualize(a, b, n, 1);
      6: Visualize(a, b, n, 2);
      0: ;
    else
      writeln('Неверный пункт');
    end;
  until k = 0;
end.
