import PlLaw.Ext

/-! DU/2016/1801: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1801
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/883" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/882" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/1311"⟩, ⟨28, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2016/882"⟩, ⟨8, "DU/2010/615"⟩, ⟨8, "DU/2003/595"⟩, ⟨9, "DU/2010/615"⟩, ⟨27, "DU/2010/615"⟩, ⟨43, "DU/2003/595"⟩, ⟨48, "DU/2010/615"⟩, ⟨50, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1801
