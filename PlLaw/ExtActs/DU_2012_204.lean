import PlLaw.Ext

/-! DU/2012/204: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_204
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/2002/142" => .uchylony
  | "DU/2006/674" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1982/19"⟩, ⟨127, "DU/1982/19"⟩, ⟨156, "DU/1982/19"⟩, ⟨193, "DU/1982/19"⟩, ⟨221, "DU/1982/19"⟩, ⟨240, "DU/1982/19"⟩, ⟨274, "DU/1982/19"⟩, ⟨321, "DU/1982/19"⟩, ⟨359, "DU/1982/19"⟩, ⟨371, "DU/1982/19"⟩, ⟨389, "DU/1982/19"⟩, ⟨424, "DU/1982/19"⟩, ⟨458, "DU/1982/19"⟩, ⟨480, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2006/674"⟩, ⟨79, "DU/2002/142"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_204
