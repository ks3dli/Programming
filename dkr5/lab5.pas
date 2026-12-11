const
  MaxN = 100000;

type
  TArr = array[1..MaxN] of integer;
  TCmp = function(x, y: integer): boolean;
  TSort = procedure(var a: TArr; l, r: integer; cmp: TCmp);

var
  a0, a, buf: TArr;
  n, k: integer;
  cnt: int64;
  cmp: TCmp;
  nameIn, nameOut: string;

function Greater(x, y: integer): boolean;
begin
  if x > y then
    Greater := true
  else
    Greater := false;
end;

function Less(x, y: integer): boolean;
begin
  if x < y then
    Less := true
  else
    Less := false;
end;

function ChooseCmp: TCmp;
var
  c: integer;
begin
  writeln('1 - по возрастанию, 2 - по убыванию');
  readln(c);
  if c = 2 then
    ChooseCmp := Less
  else
    ChooseCmp := Greater;
end;

procedure ReadData(name: string; var a: TArr; var n: integer);
var
  f: text;
  i: integer;
begin
  if FileExists(name) then
  begin
    Assign(f, name);
    Reset(f);
    Read(f, n);
    i := 1;
    while i <= n do
    begin
      Read(f, a[i]);
      i := i + 1;
    end;
    Close(f);
  end
  else
  begin
    writeln('Файл не найден');
    n := 0;
  end;
end;

procedure CopyArr(var src, dst: TArr; n: integer);
var
  i: integer;
begin
  i := 1;
  while i <= n do
  begin
    dst[i] := src[i];
    i := i + 1;
  end;
end;

procedure WriteData(name: string; var a: TArr; n: integer);
var
  f: text;
  i: integer;
begin
  Assign(f, name);
  Rewrite(f);
  writeln(f, n);
  i := 1;
  while i <= n do
  begin
    write(f, a[i], ' ');
    i := i + 1;
  end;
  Close(f);
  writeln('Данные записаны в файл');
end;

procedure Swap(var a: TArr; i, j: integer);
var
  c: integer;
begin
  c := a[i];
  a[i] := a[j];
  a[j] := c;
end;

procedure Bubble(var a: TArr; l, r: integer; cmp: TCmp);
var
  i, j: integer;
  f: boolean;
begin
  i := l;
  while i <= r - 1 do
  begin
    j := l;
    while j <= r + l - i - 1 do
    begin
      cnt := cnt + 1;
      f := cmp(a[j], a[j + 1]);
      if f then
        Swap(a, j, j + 1);
      j := j + 1;
    end;
    i := i + 1;
  end;
end;

procedure Merge(var a: TArr; l, m, r: integer; cmp: TCmp);
var
  i, j, k: integer;
  f: boolean;
begin
  i := l;
  j := m + 1;
  k := l;
  while (i <= m) and (j <= r) do
  begin
    cnt := cnt + 1;
    f := cmp(a[i], a[j]);
    if f then
    begin
      buf[k] := a[j];
      j := j + 1;
    end
    else
    begin
      buf[k] := a[i];
      i := i + 1;
    end;
    k := k + 1;
  end;
  while i <= m do
  begin
    buf[k] := a[i];
    i := i + 1;
    k := k + 1;
  end;
  while j <= r do
  begin
    buf[k] := a[j];
    j := j + 1;
    k := k + 1;
  end;
  k := l;
  while k <= r do
  begin
    a[k] := buf[k];
    k := k + 1;
  end;
end;

procedure MergeSort(var a: TArr; l, r: integer; cmp: TCmp);
var
  m: integer;
begin
  if l < r then
  begin
    m := (l + r) div 2;
    MergeSort(a, l, m, cmp);
    MergeSort(a, m + 1, r, cmp);
    Merge(a, l, m, r, cmp);
  end;
end;

procedure Run(sort: TSort; var a0, a: TArr; n: integer; cmp: TCmp);
var
  t0, t1: integer;
begin
  if n = 0 then
    writeln('Сначала считайте данные')
  else
  begin
    CopyArr(a0, a, n);
    cnt := 0;
    t0 := Milliseconds;
    sort(a, 1, n, cmp);
    t1 := Milliseconds;
    writeln('Время, мс: ', t1 - t0);
    writeln('Сравнений: ', cnt);
  end;
end;

begin
  n := 0;
  cmp := Greater;
  repeat
    writeln;
    writeln('1 - считать данные из файла');
    writeln('2 - выбрать компаратор');
    writeln('3 - сортировка пузырьком');
    writeln('4 - сортировка слиянием');
    writeln('5 - записать данные в файл');
    writeln('0 - выход');
    write('Выберите пункт меню: ');
    readln(k);
    case k of
      1: begin
           write('Введите имя входного файла: ');
           readln(nameIn);
           ReadData(nameIn, a0, n);
           CopyArr(a0, a, n);
         end;
      2: cmp := ChooseCmp();
      3: Run(Bubble, a0, a, n, cmp);
      4: Run(MergeSort, a0, a, n, cmp);
      5: begin
           write('Введите имя выходного файла: ');
           readln(nameOut);
           WriteData(nameOut, a, n);
         end;
      0: ;
    else
      writeln('Неверный пункт');
    end;
  until k = 0;
end.
