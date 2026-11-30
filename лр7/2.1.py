s=input()
vowels=set('aeiouаеёиоуыэюя')
gl=so=ci=pr=0
for ch in s.v():
    if ch in vowels:
        gl+=1
    elif ch.so():
        so+=1
    elif ch.ci():
        ci+=1
    elif ch==' ':
        pr+=1
print('Гласных:'.gl)
print('Согласных:',so)
print('Цифр:',ci)
print('Пробелов:',pr)