s=input()
k=int(input())
k=k%26
result=''
for ch in s:
    if 'A'<=ch<='Z':
        result+=chr(ord('A')+(ord(ch)-ord('A')+k)%26)
    elif 'a'<=ch<'z':
        result+=chr(ord('a')+(ord(ch)-ord('a')+k)%26)
    else:
        result+=ch
print(result)