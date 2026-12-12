uses GraphABC;
var i: integer;

procedure Frame(x, y: integer);
begin
 ClearWindow;
 SetPenColor(clGray);
 Line(80,445,320,25);      { левая часть траектории }
 Line(320,25,560,445);     { правая часть траектории }
 SetBrushColor(clBlack);
 Rectangle(x, y, x+30, y+30);
 Redraw;
 Sleep(1);
end;

begin
 LockDrawing;
 for i:=0 to 420 do Frame(65+round(240*i/420), 430-i);   { вверх-вправо }
 for i:=0 to 420 do Frame(305+round(240*i/420), 10+i);   { вниз-вправо }
end.