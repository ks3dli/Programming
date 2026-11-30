s=input()
col=0
for i in range(len(s)):
    if s[i]!=' ' and (i==0 or s[i-1]==' '):
        col+=1
print(col,'слов')