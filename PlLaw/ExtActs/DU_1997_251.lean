import PlLaw.Ext

/-! DU/1997/251: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_251
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/500" => .uchylony
  | "DU/1945/271" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1996/102" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨114, "DU/1990/191"⟩, ⟨114, "DU/1990/253"⟩, ⟨114, "DU/1990/541"⟩, ⟨114, "DU/1991/151"⟩, ⟨114, "DU/1992/20"⟩, ⟨114, "DU/1993/180"⟩, ⟨114, "DU/1994/3"⟩, ⟨114, "DU/1994/285"⟩, ⟨114, "DU/1996/102"⟩, ⟨114, "DU/1996/496"⟩, ⟨114, "DU/1997/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨144, "DU/1928/500"⟩, ⟨144, "DU/1945/271"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_251
