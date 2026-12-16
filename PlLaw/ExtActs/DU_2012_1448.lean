import PlLaw.Ext

/-! DU/2012/1448: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1448
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨32, "DU/1991/350"⟩, ⟨35, "DU/1992/86"⟩, ⟨38, "DU/2001/25"⟩, ⟨38, "DU/1997/602"⟩, ⟨39, "DU/2003/1152"⟩, ⟨40, "DU/2004/535"⟩, ⟨43, "DU/2005/202"⟩, ⟨43, "DU/1997/602"⟩, ⟨44, "DU/2006/1635"⟩, ⟨62, "DU/2004/535"⟩, ⟨71, "DU/1991/350"⟩, ⟨71, "DU/2003/1152"⟩, ⟨71, "DU/2005/202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1448
