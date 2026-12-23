import PlLaw.Ext

/-! DU/2022/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/849" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/2069" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2120"⟩, ⟨0, "DU/2008/1570"⟩, ⟨5, "DU/1991/350"⟩, ⟨6, "DU/2004/2135"⟩, ⟨7, "DU/2009/417"⟩, ⟨11, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2069"⟩, ⟨5, "DU/2021/1128"⟩, ⟨6, "DU/2021/1285"⟩, ⟨7, "DU/2020/849"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_64
