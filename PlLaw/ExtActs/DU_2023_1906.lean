import PlLaw.Ext

/-! DU/2023/1906: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1906
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/2389" => .obowiazujacy
  | "DU/2023/1906" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/1668"⟩, ⟨13, "DU/1989/163"⟩, ⟨15, "DU/2019/2019"⟩, ⟨17, "DU/2019/2019"⟩, ⟨18, "DU/1997/741"⟩, ⟨20, "DU/1997/741"⟩, ⟨28, "DU/2008/1227"⟩, ⟨41, "DU/1994/414"⟩, ⟨43, "DU/1997/741"⟩, ⟨49, "DU/1997/741"⟩, ⟨49, "DU/2017/1566"⟩, ⟨51, "DU/1985/60"⟩, ⟨52, "DU/1991/400"⟩, ⟨54, "DU/2003/1568"⟩, ⟨55, "DU/1989/163"⟩, ⟨73, "DU/1997/741"⟩, ⟨75, "DU/2003/717"⟩, ⟨84, "DU/1960/168"⟩, ⟨85, "DU/1994/414"⟩, ⟨86, "DU/2015/1777"⟩, ⟨109, "DU/1997/741"⟩, ⟨121, "DU/1960/168"⟩, ⟨123, "DU/2008/1227"⟩, ⟨124, "DU/2008/1227"⟩, ⟨126, "DU/2003/717"⟩, ⟨136, "DU/2004/880"⟩, ⟨141, "DU/1991/444"⟩, ⟨146, "DU/1994/414"⟩, ⟨151, "DU/2017/1566"⟩, ⟨152, "DU/2017/1566"⟩, ⟨158, "DU/2008/1227"⟩, ⟨185, "DU/1997/741"⟩, ⟨187, "DU/1994/414"⟩, ⟨198, "DU/1997/741"⟩, ⟨199, "DU/1997/741"⟩, ⟨217, "DU/2017/1566"⟩, ⟨220, "DU/1997/741"⟩, ⟨234, "DU/1995/78"⟩, ⟨236, "DU/1997/741"⟩, ⟨242, "DU/1960/168"⟩, ⟨244, "DU/1960/168"⟩, ⟨246, "DU/2002/1270"⟩, ⟨250, "DU/1960/168"⟩, ⟨251, "DU/1960/168"⟩, ⟨256, "DU/1997/741"⟩, ⟨257, "DU/2023/1906"⟩, ⟨258, "DU/2023/1906"⟩, ⟨259, "DU/2008/1227"⟩, ⟨262, "DU/2009/700"⟩, ⟨262, "DU/2010/963"⟩, ⟨262, "DU/2011/789"⟩, ⟨262, "DU/2015/1265"⟩, ⟨262, "DU/2017/820"⟩, ⟨262, "DU/2018/1089"⟩, ⟨262, "DU/2019/630"⟩, ⟨262, "DU/2019/1589"⟩, ⟨262, "DU/2019/1924"⟩, ⟨262, "DU/2021/1551"⟩, ⟨262, "DU/2023/1906"⟩, ⟨262, "DU/2021/2389"⟩, ⟨264, "DU/2023/1906"⟩, ⟨265, "DU/2010/963"⟩, ⟨265, "DU/2015/1265"⟩, ⟨265, "DU/2017/820"⟩, ⟨265, "DU/2019/1589"⟩, ⟨265, "DU/2019/1924"⟩, ⟨265, "DU/2021/1551"⟩, ⟨265, "DU/2023/1906"⟩, ⟨268, "DU/2010/963"⟩, ⟨268, "DU/2015/1265"⟩, ⟨268, "DU/2017/820"⟩, ⟨268, "DU/2019/1589"⟩, ⟨268, "DU/2019/1924"⟩, ⟨268, "DU/2021/1551"⟩, ⟨268, "DU/2023/1906"⟩, ⟨269, "DU/2010/963"⟩, ⟨269, "DU/2015/1265"⟩, ⟨269, "DU/2017/820"⟩, ⟨269, "DU/2019/1589"⟩, ⟨269, "DU/2019/1924"⟩, ⟨269, "DU/2021/1551"⟩, ⟨269, "DU/2023/1906"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨262, "DU/2018/1496"⟩, ⟨265, "DU/2018/1496"⟩, ⟨268, "DU/2018/1496"⟩, ⟨269, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1906
