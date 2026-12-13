import PlLaw.Ext

/-! DU/2015/979: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_979
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2014/121" => .uchylony
  | "DU/2014/1446" => .uchylony
  | "DU/2015/397" => .obowiazujacy
  | "DU/2015/748" => .uchylony
  | "DU/2015/774" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨5, "DU/1998/1118"⟩, ⟨9, "DU/2015/397"⟩, ⟨10, "DU/2015/397"⟩, ⟨10, "DU/2015/774"⟩, ⟨10, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/121"⟩, ⟨5, "DU/2015/748"⟩, ⟨10, "DU/2014/1446"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_979
