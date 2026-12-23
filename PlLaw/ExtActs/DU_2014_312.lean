import PlLaw.Ext

/-! DU/2014/312: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_312
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/1054" => .uchylony
  | "DU/2011/397" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1282" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2013/186" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨9, "DU/1991/350"⟩, ⟨18, "DU/1992/86"⟩, ⟨27, "DU/1997/602"⟩, ⟨32, "DU/1999/930"⟩, ⟨33, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1054"⟩, ⟨9, "DU/2012/361"⟩, ⟨18, "DU/2011/397"⟩, ⟨27, "DU/2012/1137"⟩, ⟨32, "DU/2013/186"⟩, ⟨33, "DU/2012/1282"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_312
