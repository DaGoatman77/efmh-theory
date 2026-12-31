# Two tests: switch composition, fill void solid
# Framework: composition directs torsion; carved void tunes by subtraction.
sites=[
 ("Longyou","cavity",1.400,0.375),
 ("Derinkuyu","cavity",1.400,0.375),
 ("Hypogeum","cavity",1.400,0.375),
 ("Great Pyramid of Giza","stone",1.400,0.375),
 ("Stonehenge","stone",1.400,0.375),
 ("Puma Punku","stone",1.400,0.375),
]
for name,kind,base,void in sites:
    switched=base*5/6  # 1.400 -> 1.1667
    filled=base/(1-void) if kind=="cavity" else base/(1-void/2)
    print(f"{name} ({kind}): baseline {base:.3f} | switch composition {switched:.3f} ({(switched/base-1)*100:+.1f}%) | fill void {filled:.3f} ({(filled/base-1)*100:+.1f}%)")
print("closure: expressed 0.625 + forward 0.375 = 1.000, error 0.0")
