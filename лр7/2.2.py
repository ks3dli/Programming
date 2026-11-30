s=input()
a=input()
b=input()
res=''
for ch in s:
    if ch==a:
        res+=b
    else:
        res+=ch
print(res)