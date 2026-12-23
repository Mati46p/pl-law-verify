import PlLaw.Ext

/-! DU/2015/1336: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1336
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2015/1320" => .obowiazujacy
  | "DU/2015/460" => .uchylony
  | "DU/2015/611" => .uchylony
  | "DU/2015/774" => .obowiazujacy
  | "DU/2015/870" => .obowiazujacy
  | "DU/2015/930" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/462"⟩, ⟨28, "DU/2015/774"⟩, ⟨28, "DU/2015/870"⟩, ⟨28, "DU/1985/60"⟩, ⟨29, "DU/1990/461"⟩, ⟨45, "DU/2015/1320"⟩, ⟨45, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1402"⟩, ⟨28, "DU/2015/460"⟩, ⟨29, "DU/2015/930"⟩, ⟨45, "DU/2015/611"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1336
