import PlLaw.Ext

/-! DU/2011/235: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_235
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/743" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2024/858"⟩, ⟨23, "DU/2008/1570"⟩, ⟨58, "DU/2017/59"⟩, ⟨59, "DU/2017/59"⟩, ⟨151, "DU/2024/858"⟩, ⟨152, "DU/2024/858"⟩, ⟨153, "DU/2018/646"⟩, ⟨184, "DU/2024/858"⟩, ⟨250, "DU/2016/1579"⟩, ⟨258, "DU/1964/93"⟩, ⟨308, "DU/2019/2019"⟩, ⟨343, "DU/2024/858"⟩, ⟨362, "DU/2016/1579"⟩, ⟨375, "DU/2024/858"⟩, ⟨376, "DU/2024/858"⟩, ⟨383, "DU/1964/93"⟩, ⟨407, "DU/1998/887"⟩, ⟨418, "DU/2024/858"⟩, ⟨424, "DU/2024/858"⟩, ⟨435, "DU/2024/858"⟩, ⟨455, "DU/2003/873"⟩, ⟨461, "DU/2009/1240"⟩, ⟨461, "DU/2022/1079"⟩, ⟨461, "DU/2006/1658"⟩, ⟨470, "DU/2009/1240"⟩, ⟨482, "DU/2009/1240"⟩, ⟨483, "DU/2009/1240"⟩, ⟨484, "DU/1997/926"⟩, ⟨497, "DU/2009/1240"⟩, ⟨497, "DU/1960/168"⟩, ⟨516, "DU/2009/1240"⟩, ⟨523, "DU/2009/1240"⟩, ⟨526, "DU/2003/873"⟩, ⟨530, "DU/2009/1240"⟩, ⟨543, "DU/2017/59"⟩, ⟨558, "DU/2024/858"⟩, ⟨585, "DU/1974/141"⟩, ⟨588, "DU/1974/141"⟩, ⟨597, "DU/2024/858"⟩, ⟨636, "DU/2025/620"⟩, ⟨651, "DU/2024/743"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨657, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_235
