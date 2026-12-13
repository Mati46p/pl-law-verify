import PlLaw.Ext

/-! DU/2013/810: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_810
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1287" => .uchylony
  | "DU/2010/489" => .obowiazujacy
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/235" => .uchylony
  | "DU/2013/805" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2002/1112"⟩, ⟨151, "DU/2013/805"⟩, ⟨151, "DU/2010/489"⟩, ⟨151, "DU/2012/951"⟩, ⟨151, "DU/1989/163"⟩, ⟨152, "DU/1989/163"⟩, ⟨155, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨151, "DU/2010/1287"⟩, ⟨155, "DU/2013/235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_810
