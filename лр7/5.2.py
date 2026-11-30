s=input()
result=''
for ch in s:
    if 'A'<=ch<='Z':
        result+=chr(ord('A')+ord('Z')-ord(ch))
    elif 'a'<=ch<='z':
        result+=chr(ord('a')+ord('z')-ord(ch))
    else:
        result+=ch
print(result)