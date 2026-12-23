import PlLaw.Ext

/-! DU/2016/394: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_394
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2012/270" => .uchylony
  | "DU/2015/1241" => .uchylony
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/218" => .obowiazujacy
  | "DU/2015/2184" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/178"⟩, ⟨0, "DU/1998/1125"⟩, ⟨1, "DU/2002/1270"⟩, ⟨2, "DU/2015/218"⟩, ⟨2, "DU/2015/1311"⟩, ⟨3, "DU/2015/1513"⟩, ⟨3, "DU/2015/2184"⟩, ⟨4, "DU/2015/1311"⟩, ⟨4, "DU/2015/1513"⟩, ⟨4, "DU/2016/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1241"⟩, ⟨1, "DU/2012/270"⟩, ⟨3, "DU/2015/1269"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_394
