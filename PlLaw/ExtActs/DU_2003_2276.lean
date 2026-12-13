import PlLaw.Ext

/-! DU/2003/2276: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2276
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2001/1117"⟩, ⟨0, "DU/2003/408"⟩, ⟨129, "DU/2003/535"⟩, ⟨129, "DU/2003/1152"⟩, ⟨129, "DU/2003/1324"⟩, ⟨129, "DU/1994/591"⟩, ⟨157, "DU/1997/769"⟩, ⟨160, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨129, "DU/2002/694"⟩, ⟨157, "DU/2001/209"⟩, ⟨160, "DU/2002/665"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2276
