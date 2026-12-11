import tkinter as tk

WIN_W = 800
WIN_H = 600
X0 = 90
XR = 770
YT = 150
Y0 = 550
cv = None


def f(x):
    y = 1 * x**3 + 2 * x**2 + (-5) * x + 10
    return y


def integral(a, b, n):
    h = (b - a) / n
    s = 0
    i = 1
    while i <= n:
        x = a + (i - 1) * h
        y = f(x)
        s = s + y
        i = i + 1
    s = s * h
    return s


def error_estimate(a, b, n):
    s1 = integral(a, b, n)
    s2 = integral(a, b, 2 * n)
    d = abs(s2 - s1)
    return d


def input_limits():
    while True:
        a, b = map(float, input('Введите a и b: ').split())
        if a < b:
            return a, b
        print('Ошибка: нужно a < b')


def input_n():
    while True:
        n = int(input('Введите n: '))
        if n > 0:
            return n
        print('Ошибка: нужно n > 0')


def num(x, p):
    s = f'{x:.{p}f}'
    return s


def draw_axes(a, b, ymin, ymax, kx, ky):
    ys = round(Y0 + ymin * ky)
    if a <= 0 and b >= 0:
        xo = 0
    else:
        xo = a
    xs = round(X0 + (xo - a) * kx)
    cv.create_line(X0, ys, XR, ys, fill='black')
    cv.create_line(xs, YT, xs, Y0, fill='black')
    cv.create_text(XR + 8, ys - 8, text='x', anchor='nw')
    cv.create_text(xs - 4, YT - 20, text='y', anchor='nw')
    i = 0
    while i <= 4:
        v = a + i * (b - a) / 4
        px = round(X0 + (v - a) * kx)
        cv.create_line(px, ys - 3, px, ys + 3, fill='black')
        t = num(v, 2)
        cv.create_text(px - 15, ys + 8, text=t, anchor='nw')
        i = i + 1
    i = 0
    while i <= 4:
        v = ymin + i * (ymax - ymin) / 4
        py = round(Y0 - (v - ymin) * ky)
        cv.create_line(xs - 3, py, xs + 3, py, fill='black')
        t = num(v, 2)
        cv.create_text(xs - 45, py - 8, text=t, anchor='nw')
        i = i + 1


def draw_curve(a, b, ymin, kx, ky):
    qx = X0
    y = f(a)
    qy = round(Y0 - (y - ymin) * ky)
    px = X0 + 1
    while px <= XR:
        x = a + (px - X0) / kx
        y = f(x)
        py = round(Y0 - (y - ymin) * ky)
        cv.create_line(qx, qy, px, py, fill='blue')
        qx = px
        qy = py
        px = px + 1


def hatch(a, b, ymin, kx, ky):
    ys = round(Y0 + ymin * ky)
    px = X0
    while px <= XR:
        x = a + (px - X0) / kx
        y = f(x)
        py = round(Y0 - (y - ymin) * ky)
        cv.create_line(px, ys, px, py, fill='red')
        px = px + 5


def rects(a, b, n, ymin, kx, ky):
    h = (b - a) / n
    ys = round(Y0 + ymin * ky)
    i = 1
    while i <= n:
        x = a + (i - 1) * h
        y = f(x)
        py = round(Y0 - (y - ymin) * ky)
        x1 = round(X0 + (i - 1) * h * kx)
        x2 = round(X0 + i * h * kx)
        cv.create_rectangle(x1, py, x2, ys, outline='green')
        i = i + 1


def show_info(a, b, n):
    s = integral(a, b, n)
    d = error_estimate(a, b, n)
    cv.create_text(10, 10, text='Фамилия: Рожнева   Вариант: 11   Лабораторная работа №4', anchor='nw')
    cv.create_text(10, 30, text='Кривая: y = x^3 + 2x^2 - 5x + 10 и ось OX', anchor='nw')
    cv.create_text(10, 50, text='Метод левых прямоугольников', anchor='nw')
    t1 = 'a = ' + num(a, 2) + ', b = ' + num(b, 2) + ', n = ' + num(n, 0)
    cv.create_text(10, 70, text=t1, anchor='nw')
    t2 = 'S = ' + num(s, 4) + ', d = ' + num(d, 4)
    cv.create_text(10, 90, text=t2, anchor='nw')


def visualize(a, b, n, mode):
    global cv
    root = tk.Tk()
    root.title('Визуализация')
    cv = tk.Canvas(root, width=WIN_W, height=WIN_H, bg='white')
    cv.pack()
    ymin = 0
    ymax = 0
    i = 0
    while i <= 200:
        x = a + i * (b - a) / 200
        y = f(x)
        if y < ymin:
            ymin = y
        if y > ymax:
            ymax = y
        i = i + 1
    kx = (XR - X0) / (b - a)
    ky = (Y0 - YT) / (ymax - ymin)
    draw_axes(a, b, ymin, ymax, kx, ky)
    draw_curve(a, b, ymin, kx, ky)
    if mode == 1:
        hatch(a, b, ymin, kx, ky)
    else:
        rects(a, b, n, ymin, kx, ky)
    show_info(a, b, n)
    root.mainloop()


a = 0
b = 2
n = 100
k = -1
while k != 0:
    print()
    print('1 - ввод пределов a, b')
    print('2 - ввод числа разбиений n')
    print('3 - вычисление площади S')
    print('4 - оценка погрешности d')
    print('5 - график со штриховкой площади')
    print('6 - график с прямоугольниками метода')
    print('0 - выход')
    k = int(input('Выберите пункт меню: '))
    match k:
        case 1:
            a, b = input_limits()
        case 2:
            n = input_n()
        case 3:
            s = integral(a, b, n)
            print(f'Площадь S = {s:.6f}')
        case 4:
            d = error_estimate(a, b, n)
            print(f'Погрешность d = {d:.6f}')
        case 5:
            visualize(a, b, n, 1)
        case 6:
            visualize(a, b, n, 2)
        case 0:
            pass
        case _:
            print('Неверный пункт')