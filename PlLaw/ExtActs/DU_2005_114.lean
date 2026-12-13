import PlLaw.Ext

/-! DU/2005/114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/577" => .uchylony
  | "DU/2001/937" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/148" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨74, "DU/1994/591"⟩, ⟨101, "DU/1994/163"⟩, ⟨720, "DU/1990/95"⟩, ⟨923, "DU/1992/428"⟩, ⟨929, "DU/1995/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/148"⟩, ⟨2, "DU/1998/1014"⟩, ⟨74, "DU/2002/694"⟩, ⟨101, "DU/1996/335"⟩, ⟨720, "DU/2001/1591"⟩, ⟨923, "DU/2001/577"⟩, ⟨929, "DU/2001/937"⟩, ⟨930, "DU/2003/148"⟩, ⟨930, "DU/1998/1014"⟩, ⟨935, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_114
