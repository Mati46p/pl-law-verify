import PlLaw.Ext

/-! DU/2016/1284: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1284
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1113" => .uchylony
  | "DU/2016/792" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2000/983"⟩, ⟨7, "DU/2000/983"⟩, ⟨32, "DU/2012/1529"⟩, ⟨35, "DU/1960/168"⟩, ⟨46, "DU/2005/1249"⟩, ⟨48, "DU/1997/776"⟩, ⟨83, "DU/1997/776"⟩, ⟨97, "DU/1960/168"⟩, ⟨115, "DU/1997/776"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/2016/1113"⟩, ⟨46, "DU/2016/792"⟩, ⟨48, "DU/2011/721"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1284
