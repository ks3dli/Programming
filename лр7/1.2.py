s=input()
k=int(input())
if 1<=k<=len(s):
    print('символ:',s[k-1])
    print('Подстрока:',s[k-1:k+2])
else:
    print('Индекс некорректен')