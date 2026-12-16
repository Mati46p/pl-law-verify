import PlLaw.Ext

/-! DU/2017/1888: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1888
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/785" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/785"⟩, ⟨0, "DU/2017/898"⟩, ⟨0, "DU/2017/1089"⟩, ⟨0, "DU/2017/1529"⟩, ⟨0, "DU/2017/1566"⟩, ⟨0, "DU/2001/627"⟩, ⟨4, "DU/2017/898"⟩, ⟨6, "DU/2017/898"⟩, ⟨9, "DU/2016/2138"⟩, ⟨9, "DU/2016/2255"⟩, ⟨9, "DU/2017/60"⟩, ⟨9, "DU/2017/962"⟩, ⟨9, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/519"⟩, ⟨9, "DU/2016/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1888
