import PlLaw.Ext

/-! DU/2008/1507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1998/887"⟩, ⟨7, "DU/1998/1118"⟩, ⟨9, "DU/1998/887"⟩, ⟨10, "DU/1998/887"⟩, ⟨11, "DU/1997/934"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/1998/1118"⟩, ⟨14, "DU/1998/1118"⟩, ⟨21, "DU/1998/887"⟩, ⟨22, "DU/1998/1118"⟩, ⟨24, "DU/1998/887"⟩, ⟨38, "DU/1998/1118"⟩, ⟨41, "DU/1998/1118"⟩, ⟨43, "DU/1998/1118"⟩, ⟨64, "DU/1998/1118"⟩, ⟨65, "DU/1998/1118"⟩, ⟨66, "DU/1998/1118"⟩, ⟨73, "DU/1998/1118"⟩, ⟨76, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1507
