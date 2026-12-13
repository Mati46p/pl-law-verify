import PlLaw.Ext

/-! DU/2023/326: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_326
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/7" => .uchylony
  | "DU/2021/1043" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1327" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1683" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2360" => .uchylony
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2569" => .uchylony
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/2745" => .obowiazujacy
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/166" => .obowiazujacy
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/181" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/285" => .uchylony
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2022/1265"⟩, ⟨5, "DU/2022/1812"⟩, ⟨5, "DU/2003/873"⟩, ⟨13, "DU/1964/296"⟩, ⟨15, "DU/2018/646"⟩, ⟨29, "DU/2022/2640"⟩, ⟨29, "DU/2011/1175"⟩, ⟨57, "DU/2022/2640"⟩, ⟨57, "DU/2022/2745"⟩, ⟨57, "DU/2023/185"⟩, ⟨57, "DU/1992/86"⟩, ⟨120, "DU/2003/873"⟩, ⟨218, "DU/2022/1726"⟩, ⟨218, "DU/2022/1855"⟩, ⟨218, "DU/2022/2339"⟩, ⟨218, "DU/2022/2600"⟩, ⟨218, "DU/2023/289"⟩, ⟨218, "DU/1997/553"⟩, ⟨284, "DU/2023/295"⟩, ⟨284, "DU/1994/591"⟩, ⟨307, "DU/1994/591"⟩, ⟨317, "DU/1964/296"⟩, ⟨329, "DU/1964/296"⟩, ⟨456, "DU/2020/2320"⟩, ⟨509, "DU/2011/1175"⟩, ⟨520, "DU/2022/2337"⟩, ⟨520, "DU/2022/2339"⟩, ⟨520, "DU/1964/93"⟩, ⟨533, "DU/1964/296"⟩, ⟨536, "DU/2022/1846"⟩, ⟨536, "DU/2022/2180"⟩, ⟨536, "DU/1983/207"⟩, ⟨537, "DU/2022/2687"⟩, ⟨537, "DU/2022/2745"⟩, ⟨537, "DU/2023/28"⟩, ⟨537, "DU/2023/185"⟩, ⟨537, "DU/1991/350"⟩, ⟨550, "DU/2022/2640"⟩, ⟨550, "DU/2022/2745"⟩, ⟨550, "DU/2023/185"⟩, ⟨550, "DU/1992/86"⟩, ⟨564, "DU/2022/2707"⟩, ⟨564, "DU/2023/180"⟩, ⟨564, "DU/1997/926"⟩, ⟨570, "DU/1998/887"⟩, ⟨571, "DU/2003/592"⟩, ⟨575, "DU/2023/181"⟩, ⟨575, "DU/2023/289"⟩, ⟨575, "DU/2005/1398"⟩, ⟨578, "DU/2006/1121"⟩, ⟨579, "DU/2022/655"⟩, ⟨579, "DU/2022/835"⟩, ⟨579, "DU/2022/2180"⟩, ⟨579, "DU/2022/2185"⟩, ⟨579, "DU/2023/180"⟩, ⟨579, "DU/2018/723"⟩, ⟨584, "DU/2023/166"⟩, ⟨584, "DU/1984/97"⟩, ⟨588, "DU/2022/2436"⟩, ⟨588, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2022/1327"⟩, ⟨13, "DU/2021/1805"⟩, ⟨15, "DU/2023/221"⟩, ⟨29, "DU/2022/2360"⟩, ⟨57, "DU/2022/2587"⟩, ⟨218, "DU/2022/1138"⟩, ⟨284, "DU/2023/120"⟩, ⟨456, "DU/2023/285"⟩, ⟨520, "DU/2022/1360"⟩, ⟨533, "DU/2021/1805"⟩, ⟨536, "DU/2021/1043"⟩, ⟨537, "DU/2022/2647"⟩, ⟨550, "DU/2022/2587"⟩, ⟨564, "DU/2022/2651"⟩, ⟨570, "DU/2022/1009"⟩, ⟨571, "DU/2022/2569"⟩, ⟨575, "DU/2022/1125"⟩, ⟨578, "DU/2020/7"⟩, ⟨579, "DU/2022/593"⟩, ⟨588, "DU/2022/1683"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_326
