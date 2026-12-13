import PlLaw.Ext

/-! DU/2015/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2011/1263" => .uchylony
  | "DU/2011/322" => .obowiazujacy
  | "DU/2012/124" => .uchylony
  | "DU/2012/908" => .obowiazujacy
  | "DU/2015/28" => .obowiazujacy
  | "DU/2015/584" => .uchylony
  | "DU/2015/699" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/28"⟩, ⟨0, "DU/2005/1485"⟩, ⟨83, "DU/1985/49"⟩, ⟨84, "DU/2001/1381"⟩, ⟨94, "DU/2015/699"⟩, ⟨95, "DU/2011/322"⟩, ⟨95, "DU/2012/908"⟩, ⟨95, "DU/2015/675"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/124"⟩, ⟨83, "DU/2011/1263"⟩, ⟨84, "DU/2008/271"⟩, ⟨94, "DU/2015/584"⟩, ⟨94, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_875
