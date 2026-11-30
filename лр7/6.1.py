s=input()
if s:
    best=max(s,key=s.count)
    print('Символ',best,'встречается',s.count(best),'раз(а)')