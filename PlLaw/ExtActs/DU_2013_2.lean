import PlLaw.Ext

/-! DU/2013/2: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_2
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2011/1263" => .uchylony
  | "DU/2012/1314" => .uchylony
  | "DU/2012/460" => .obowiazujacy
  | "DU/2012/591" => .uchylony
  | "DU/2012/892" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨3, "DU/2012/460"⟩, ⟨3, "DU/2012/892"⟩, ⟨3, "DU/1985/49"⟩, ⟨4, "DU/1995/439"⟩, ⟨5, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨3, "DU/2011/1263"⟩, ⟨4, "DU/2012/591"⟩, ⟨5, "DU/2012/1314"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_2
