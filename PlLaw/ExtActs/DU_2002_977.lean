import PlLaw.Ext

/-! DU/2002/977: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_977
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2002/34" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/150"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1995/261"⟩, ⟨0, "DU/1996/460"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2002/34"⟩, ⟨14, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_977
