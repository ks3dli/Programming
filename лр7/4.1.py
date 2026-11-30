s=input()
t=''
for ch in s:
    if ch!=' ':
        t+=ch.lower()
if t==t[::-1]:
    print('Палиндром')
else:
    print('Не палиндром')