s=input()
ds=''
for word in s.split():
    if len(word)>len(ds):
        ds=word
print(ds)