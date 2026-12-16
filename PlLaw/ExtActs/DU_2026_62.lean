import PlLaw.Ext

/-! DU/2026/62: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_62
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨6, "DU/2009/1240"⟩, ⟨7, "DU/2009/1240"⟩, ⟨8, "DU/2009/1240"⟩, ⟨9, "DU/2009/1240"⟩, ⟨11, "DU/2020/568"⟩, ⟨12, "DU/2022/583"⟩, ⟨40, "DU/1999/1255"⟩, ⟨50, "DU/1982/19"⟩, ⟨60, "DU/2001/1071"⟩, ⟨70, "DU/1998/887"⟩, ⟨72, "DU/2008/1656"⟩, ⟨76, "DU/2025/620"⟩, ⟨77, "DU/2018/2192"⟩, ⟨78, "DU/2006/1121"⟩, ⟨126, "DU/2009/1240"⟩, ⟨205, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_62
