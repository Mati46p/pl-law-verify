import PlLaw.Ext

/-! DU/2004/625: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_625
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1999/752" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1002" => .uchylony
  | "DU/2003/1590" => .uchylony
  | "DU/2004/533" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨73, "DU/1960/168"⟩, ⟨833, "DU/1997/724"⟩, ⟨837, "DU/2001/1381"⟩, ⟨860, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨833, "DU/2003/1002"⟩, ⟨837, "DU/2004/533"⟩, ⟨841, "DU/2003/1590"⟩, ⟨854, "DU/1999/752"⟩, ⟨854, "DU/1997/369"⟩, ⟨866, "DU/1999/752"⟩, ⟨866, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_625
