import PlLaw.Ext

/-! DU/2015/2323: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2323
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2011/1375" => .uchylony
  | "DU/2012/576" => .uchylony
  | "DU/2013/1715" => .uchylony
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/748" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/740"⟩, ⟨10, "DU/1999/549"⟩, ⟨11, "DU/2015/1916"⟩, ⟨11, "DU/1994/535"⟩, ⟨11, "DU/1999/549"⟩, ⟨31, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2012/576"⟩, ⟨11, "DU/2011/1375"⟩, ⟨31, "DU/2015/748"⟩, ⟨33, "DU/2013/1715"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2323
