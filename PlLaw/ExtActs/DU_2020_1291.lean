import PlLaw.Ext

/-! DU/2020/1291: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1291
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨264, "DU/1950/336"⟩, ⟨274, "DU/1991/350"⟩, ⟨274, "DU/1997/152"⟩, ⟨275, "DU/1998/887"⟩, ⟨276, "DU/2009/1708"⟩, ⟨311, "DU/2011/654"⟩, ⟨327, "DU/2011/654"⟩, ⟨343, "DU/2011/657"⟩, ⟨367, "DU/2011/657"⟩, ⟨403, "DU/1950/336"⟩, ⟨403, "DU/2009/1708"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1291
