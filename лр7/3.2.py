s=input()
word=''
for ch in s:
    if ch!=' ':
        word+=ch
    else:
        if word!='':
            print(word)
        word=''
if word!='':
    print(word)