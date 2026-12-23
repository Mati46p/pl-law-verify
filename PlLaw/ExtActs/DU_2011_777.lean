import PlLaw.Ext

/-! DU/2011/777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2010/1190" => .uchylony
  | "DU/2010/1494" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/134" => .uchylony
  | "DU/2011/172" => .uchylony
  | "DU/2011/550" => .obowiazujacy
  | "DU/2011/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨3, "DU/2000/985"⟩, ⟨4, "DU/2008/1458"⟩, ⟨4, "DU/2009/1241"⟩, ⟨4, "DU/2010/1494"⟩, ⟨5, "DU/2011/112"⟩, ⟨5, "DU/2011/550"⟩, ⟨5, "DU/2011/588"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1591"⟩, ⟨5, "DU/2011/134"⟩, ⟨6, "DU/2010/1190"⟩, ⟨6, "DU/2011/172"⟩, ⟨6, "DU/1998/602"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_777
