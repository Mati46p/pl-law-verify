import PlLaw.Ext

/-! DU/2015/2026: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2026
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1649" => .uchylony
  | "DU/2015/1182" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1782" => .obowiazujacy
  | "DU/2015/1881" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2000/1158"⟩, ⟨31, "DU/2015/1240"⟩, ⟨32, "DU/1991/235"⟩, ⟨33, "DU/2015/1782"⟩, ⟨33, "DU/1989/92"⟩, ⟨34, "DU/1991/234"⟩, ⟨59, "DU/2015/1240"⟩, ⟨60, "DU/1991/235"⟩, ⟨61, "DU/1989/92"⟩, ⟨62, "DU/1991/234"⟩, ⟨87, "DU/2006/1658"⟩, ⟨88, "DU/2015/1240"⟩, ⟨89, "DU/1991/235"⟩, ⟨90, "DU/1989/92"⟩, ⟨91, "DU/1991/234"⟩, ⟨108, "DU/2014/1146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/2015/1182"⟩, ⟨34, "DU/2015/1881"⟩, ⟨87, "DU/2014/1649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2026
