s=input()
ok=False
if s.count('@')==1 and ' ' not in s:
    tail=s[s.index('@')+1:]
    if '.' in tail:
        ok=True
print('Корректный email' if ok else 'НЕкорректный email')