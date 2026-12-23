import PlLaw.Ext

/-! DU/2001/1351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1997/939"⟩, ⟨9, "DU/2012/855"⟩, ⟨10, "DU/2005/1538"⟩, ⟨21, "DU/2011/1175"⟩, ⟨33, "DU/2003/535"⟩, ⟨33, "DU/2015/978"⟩, ⟨41, "DU/2005/1538"⟩, ⟨52, "DU/2003/535"⟩, ⟨55, "DU/2003/535"⟩, ⟨61, "DU/2003/535"⟩, ⟨63, "DU/2003/535"⟩, ⟨94, "DU/2003/535"⟩, ⟨94, "DU/2005/1538"⟩, ⟨95, "DU/2003/535"⟩, ⟨97, "DU/2003/535"⟩, ⟨100, "DU/2005/1538"⟩, ⟨101, "DU/2005/1538"⟩, ⟨152, "DU/1960/168"⟩, ⟨155, "DU/1999/999"⟩, ⟨157, "DU/2000/1037"⟩, ⟨182, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1351
