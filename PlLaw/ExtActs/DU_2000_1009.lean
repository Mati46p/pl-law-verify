import PlLaw.Ext

/-! DU/2000/1009: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1009
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1996/261"⟩, ⟨22, "DU/1996/496"⟩, ⟨22, "DU/1996/622"⟩, ⟨22, "DU/1997/43"⟩, ⟨22, "DU/1997/679"⟩, ⟨22, "DU/1997/686"⟩, ⟨22, "DU/1997/734"⟩, ⟨22, "DU/1997/775"⟩, ⟨22, "DU/1998/1126"⟩, ⟨22, "DU/2000/306"⟩, ⟨22, "DU/2000/552"⟩, ⟨22, "DU/2000/718"⟩, ⟨22, "DU/2000/985"⟩, ⟨22, "DU/1990/95"⟩, ⟨23, "DU/1998/578"⟩, ⟨23, "DU/2000/136"⟩, ⟨23, "DU/2000/306"⟩, ⟨23, "DU/2000/552"⟩, ⟨23, "DU/2000/718"⟩, ⟨23, "DU/2000/985"⟩, ⟨24, "DU/1998/576"⟩, ⟨24, "DU/1998/1060"⟩, ⟨24, "DU/1998/1126"⟩, ⟨24, "DU/2000/136"⟩, ⟨24, "DU/2000/306"⟩, ⟨24, "DU/2000/718"⟩, ⟨24, "DU/2000/985"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/1996/74"⟩, ⟨22, "DU/1998/1014"⟩, ⟨23, "DU/1998/1014"⟩, ⟨24, "DU/1998/1014"⟩, ⟨24, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1009
