import PlLaw.Ext

/-! DU/2009/100: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_100
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/818" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2166" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2023/1103" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1259" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/140" => .uchylony
  | "DU/2023/203" => .obowiazujacy
  | "DU/2023/30" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/203"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/100"⟩, ⟨1, "DU/2023/203"⟩, ⟨12, "DU/2022/2337"⟩, ⟨12, "DU/2022/2339"⟩, ⟨12, "DU/2023/326"⟩, ⟨12, "DU/2023/1285"⟩, ⟨12, "DU/1964/93"⟩, ⟨35, "DU/2022/1812"⟩, ⟨35, "DU/2022/1933"⟩, ⟨35, "DU/2022/2185"⟩, ⟨35, "DU/2023/412"⟩, ⟨35, "DU/2023/825"⟩, ⟨35, "DU/2019/2019"⟩, ⟨36, "DU/2016/1920"⟩, ⟨37, "DU/2023/1113"⟩, ⟨37, "DU/2016/1920"⟩, ⟨37, "DU/1997/741"⟩, ⟨55, "DU/2023/1273"⟩, ⟨55, "DU/2009/1240"⟩, ⟨57, "DU/2019/2019"⟩, ⟨58, "DU/2019/2019"⟩, ⟨62, "DU/1964/296"⟩, ⟨66, "DU/2019/2019"⟩, ⟨68, "DU/1964/93"⟩, ⟨84, "DU/2019/2019"⟩, ⟨113, "DU/2022/1488"⟩, ⟨113, "DU/2022/2280"⟩, ⟨113, "DU/2022/2436"⟩, ⟨113, "DU/2023/739"⟩, ⟨113, "DU/2023/825"⟩, ⟨113, "DU/2000/1037"⟩, ⟨114, "DU/2000/1037"⟩, ⟨119, "DU/1964/93"⟩, ⟨131, "DU/2009/1240"⟩, ⟨132, "DU/2020/818"⟩, ⟨132, "DU/2022/1079"⟩, ⟨132, "DU/2014/1146"⟩, ⟨137, "DU/2019/1572"⟩, ⟨138, "DU/2023/203"⟩, ⟨152, "DU/2016/831"⟩, ⟨162, "DU/2023/1273"⟩, ⟨162, "DU/2006/1658"⟩, ⟨162, "DU/2014/1146"⟩, ⟨180, "DU/2008/1058"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/30"⟩, ⟨12, "DU/2022/1360"⟩, ⟨35, "DU/2022/1710"⟩, ⟨36, "DU/2023/140"⟩, ⟨37, "DU/2023/344"⟩, ⟨55, "DU/2023/1270"⟩, ⟨62, "DU/2021/1805"⟩, ⟨113, "DU/2022/1467"⟩, ⟨137, "DU/2023/1103"⟩, ⟨152, "DU/2021/2166"⟩, ⟨162, "DU/2023/1259"⟩, ⟨180, "DU/2005/1420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_100
