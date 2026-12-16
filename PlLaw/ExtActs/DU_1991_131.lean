import PlLaw.Ext

/-! DU/1991/131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1977/162" => .uchylony
  | "DU/1977/164" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/812" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2025/1535" => .obowiazujacy
  | "DU/2025/1668" => .obowiazujacy
  | "DU/2025/409" => .obowiazujacy
  | "DU/2026/252" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2017/1566"⟩, ⟨30, "DU/2017/1566"⟩, ⟨107, "DU/2021/234"⟩, ⟨116, "DU/2021/234"⟩, ⟨145, "DU/2021/234"⟩, ⟨149, "DU/2021/234"⟩, ⟨164, "DU/2011/981"⟩, ⟨173, "DU/2011/981"⟩, ⟨175, "DU/2021/234"⟩, ⟨184, "DU/2021/234"⟩, ⟨188, "DU/2021/234"⟩, ⟨190, "DU/2021/234"⟩, ⟨192, "DU/2021/234"⟩, ⟨198, "DU/2021/234"⟩, ⟨204, "DU/2021/234"⟩, ⟨216, "DU/2004/880"⟩, ⟨216, "DU/2021/234"⟩, ⟨218, "DU/1993/211"⟩, ⟨222, "DU/2002/1204"⟩, ⟨222, "DU/2005/565"⟩, ⟨222, "DU/2020/2320"⟩, ⟨227, "DU/2021/234"⟩, ⟨230, "DU/2021/234"⟩, ⟨242, "DU/2000/1037"⟩, ⟨243, "DU/2015/978"⟩, ⟨244, "DU/2003/535"⟩, ⟨245, "DU/1964/93"⟩, ⟨260, "DU/2021/234"⟩, ⟨269, "DU/1960/168"⟩, ⟨280, "DU/1993/211"⟩, ⟨318, "DU/1989/163"⟩, ⟨321, "DU/2021/234"⟩, ⟨328, "DU/2021/234"⟩, ⟨347, "DU/2003/1568"⟩, ⟨348, "DU/2001/812"⟩, ⟨357, "DU/2019/1214"⟩, ⟨358, "DU/2001/812"⟩, ⟨389, "DU/1933/311"⟩, ⟨389, "DU/2003/1568"⟩, ⟨410, "DU/2004/880"⟩, ⟨413, "DU/2005/565"⟩, ⟨419, "DU/1960/168"⟩, ⟨420, "DU/1960/168"⟩, ⟨473, "DU/2008/1227"⟩, ⟨483, "DU/2008/1227"⟩, ⟨484, "DU/2017/1566"⟩, ⟨487, "DU/2004/880"⟩, ⟨490, "DU/2004/880"⟩, ⟨499, "DU/2008/1227"⟩, ⟨501, "DU/2008/1227"⟩, ⟨564, "DU/2010/489"⟩, ⟨586, "DU/2010/1228"⟩, ⟨589, "DU/2002/1204"⟩, ⟨651, "DU/2022/1250"⟩, ⟨653, "DU/2011/1368"⟩, ⟨657, "DU/1997/44"⟩, ⟨661, "DU/2016/542"⟩, ⟨663, "DU/2017/1566"⟩, ⟨664, "DU/2017/1566"⟩, ⟨668, "DU/2004/880"⟩, ⟨672, "DU/2008/1227"⟩, ⟨673, "DU/2021/1718"⟩, ⟨674, "DU/2003/1568"⟩, ⟨675, "DU/2011/981"⟩, ⟨676, "DU/2018/317"⟩, ⟨679, "DU/2024/731"⟩, ⟨697, "DU/1960/168"⟩, ⟨703, "DU/1997/44"⟩, ⟨705, "DU/1960/168"⟩, ⟨707, "DU/2019/125"⟩, ⟨729, "DU/2015/222"⟩, ⟨924, "DU/2001/1545"⟩, ⟨924, "DU/2011/1368"⟩, ⟨925, "DU/2001/1545"⟩, ⟨929, "DU/2001/1148"⟩, ⟨934, "DU/2021/234"⟩, ⟨935, "DU/2021/234"⟩, ⟨952, "DU/2025/409"⟩, ⟨953, "DU/2025/1535"⟩, ⟨961, "DU/2026/252"⟩, ⟨989, "DU/2025/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨947, "DU/1977/162"⟩, ⟨948, "DU/1977/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_131
