import PlLaw.Ext

/-! DU/2003/873: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_873
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1799" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2003/594"⟩, ⟨148, "DU/2000/306"⟩, ⟨148, "DU/2001/924"⟩, ⟨148, "DU/2001/1799"⟩, ⟨148, "DU/2003/535"⟩, ⟨160, "DU/2001/1189"⟩, ⟨160, "DU/2002/2"⟩, ⟨160, "DU/2003/408"⟩, ⟨160, "DU/2003/535"⟩, ⟨160, "DU/1997/769"⟩, ⟨246, "DU/1974/141"⟩, ⟨284, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2003/148"⟩, ⟨8, "DU/2003/391"⟩, ⟨8, "DU/1998/1014"⟩, ⟨148, "DU/2002/984"⟩, ⟨148, "DU/2003/391"⟩, ⟨160, "DU/2001/209"⟩, ⟨160, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_873
