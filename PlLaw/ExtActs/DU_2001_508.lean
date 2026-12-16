import PlLaw.Ext

/-! DU/2001/508: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_508
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1972/272" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/49" => .obowiazujacy
  | "DU/1975/51" => .obowiazujacy
  | "DU/1985/17" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1991/303" => .obowiazujacy
  | "DU/1992/498" => .uchylony
  | "DU/1993/117" => .uchylony
  | "DU/1993/118" => .uchylony
  | "DU/1993/14" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/46" => .uchylony
  | "DU/1993/514" => .obowiazujacy
  | "DU/1994/331" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/129" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/598" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2016/2" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/213" => .obowiazujacy
  | "DU/2021/324" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1691" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/303" => .uchylony
  | "DU/2023/57" => .uchylony
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/508"⟩, ⟨1, "DU/2022/2185"⟩, ⟨2, "DU/2023/588"⟩, ⟨4, "DU/2022/2185"⟩, ⟨5, "DU/2023/588"⟩, ⟨20, "DU/1975/51"⟩, ⟨22, "DU/1975/49"⟩, ⟨24, "DU/1993/514"⟩, ⟨24, "DU/1993/515"⟩, ⟨25, "DU/2003/129"⟩, ⟨25, "DU/2003/130"⟩, ⟨72, "DU/2005/565"⟩, ⟨74, "DU/2002/1204"⟩, ⟨210, "DU/1991/303"⟩, ⟨210, "DU/1994/330"⟩, ⟨312, "DU/1964/93"⟩, ⟨448, "DU/2021/213"⟩, ⟨448, "DU/2003/1300"⟩, ⟨702, "DU/2005/565"⟩, ⟨765, "DU/1964/296"⟩, ⟨838, "DU/1964/93"⟩, ⟨1126, "DU/2016/2"⟩, ⟨1126, "DU/2003/598"⟩, ⟨1164, "DU/2001/509"⟩, ⟨1192, "DU/2005/565"⟩, ⟨1222, "DU/1960/168"⟩, ⟨1223, "DU/1960/168"⟩, ⟨1225, "DU/1960/168"⟩, ⟨1267, "DU/1960/168"⟩, ⟨1269, "DU/1960/168"⟩, ⟨1270, "DU/1960/168"⟩, ⟨1293, "DU/1960/168"⟩, ⟨1365, "DU/1960/168"⟩, ⟨1367, "DU/1960/168"⟩, ⟨1378, "DU/2011/1092"⟩, ⟨1442, "DU/1964/93"⟩, ⟨1535, "DU/2008/1505"⟩, ⟨1536, "DU/2022/1700"⟩, ⟨1536, "DU/2022/2140"⟩, ⟨1536, "DU/2023/240"⟩, ⟨1536, "DU/2023/641"⟩, ⟨1536, "DU/1974/141"⟩, ⟨1555, "DU/1974/141"⟩, ⟨1560, "DU/1974/141"⟩, ⟨1652, "DU/1964/296"⟩, ⟨1673, "DU/1993/211"⟩, ⟨1674, "DU/2002/1204"⟩, ⟨1748, "DU/1997/554"⟩, ⟨1748, "DU/1997/770"⟩, ⟨1749, "DU/1989/192"⟩, ⟨1749, "DU/1997/554"⟩, ⟨1750, "DU/1997/554"⟩, ⟨1750, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/324"⟩, ⟨72, "DU/2023/57"⟩, ⟨74, "DU/2020/344"⟩, ⟨765, "DU/2021/1805"⟩, ⟨1164, "DU/2023/303"⟩, ⟨1378, "DU/2020/224"⟩, ⟨1535, "DU/2022/1691"⟩, ⟨1536, "DU/2022/1510"⟩, ⟨1673, "DU/2022/1233"⟩, ⟨1748, "DU/1993/117"⟩, ⟨1748, "DU/1972/272"⟩, ⟨1749, "DU/1985/17"⟩, ⟨1749, "DU/1993/46"⟩, ⟨1749, "DU/1994/331"⟩, ⟨1750, "DU/1992/498"⟩, ⟨1751, "DU/1993/118"⟩, ⟨1752, "DU/1993/14"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_508
