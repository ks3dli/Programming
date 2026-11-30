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
        case 0:
            pass
        case _:
            print('Неверный пункт')