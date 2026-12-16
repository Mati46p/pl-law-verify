import PlLaw.Ext

/-! DU/2001/497: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_497
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/124" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1998/603" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨143, "DU/1997/679"⟩, ⟨145, "DU/1998/578"⟩, ⟨217, "DU/1998/576"⟩, ⟨281, "DU/1997/679"⟩, ⟨306, "DU/1998/603"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨60, "DU/1998/602"⟩, ⟨214, "DU/1995/368"⟩, ⟨283, "DU/1998/577"⟩, ⟨289, "DU/1990/124"⟩, ⟨290, "DU/1994/195"⟩, ⟨295, "DU/1998/602"⟩, ⟨320, "DU/1998/1014"⟩, ⟨325, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_497
