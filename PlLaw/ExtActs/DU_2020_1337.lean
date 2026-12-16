import PlLaw.Ext

/-! DU/2020/1337: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1337
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/322"⟩, ⟨41, "DU/1985/49"⟩, ⟨42, "DU/1996/55"⟩, ⟨45, "DU/2001/25"⟩, ⟨46, "DU/2003/1936"⟩, ⟨48, "DU/2005/1485"⟩, ⟨53, "DU/2007/493"⟩, ⟨59, "DU/2005/565"⟩, ⟨78, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨47, "DU/2003/2275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1337
