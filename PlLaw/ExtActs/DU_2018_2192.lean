import PlLaw.Ext

/-! DU/2018/2192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/743" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2019/1696"⟩, ⟨5, "DU/2022/1812"⟩, ⟨6, "DU/2026/1556"⟩, ⟨8, "DU/1997/776"⟩, ⟨12, "DU/1991/350"⟩, ⟨14, "DU/2009/1240"⟩, ⟨15, "DU/1998/887"⟩, ⟨16, "DU/2019/1622"⟩, ⟨19, "DU/2019/1622"⟩, ⟨22, "DU/2003/1268"⟩, ⟨26, "DU/2016/1155"⟩, ⟨29, "DU/1998/887"⟩, ⟨46, "DU/2019/1696"⟩, ⟨49, "DU/2022/1812"⟩, ⟨50, "DU/2026/1556"⟩, ⟨53, "DU/2019/1622"⟩, ⟨56, "DU/2003/1268"⟩, ⟨68, "DU/2026/986"⟩, ⟨80, "DU/2024/1572"⟩, ⟨86, "DU/2009/1240"⟩, ⟨141, "DU/1960/168"⟩, ⟨161, "DU/2009/1240"⟩, ⟨162, "DU/2009/1240"⟩, ⟨176, "DU/2016/1579"⟩, ⟨182, "DU/2022/1812"⟩, ⟨199, "DU/2019/743"⟩, ⟨201, "DU/2009/1240"⟩, ⟨202, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2192
