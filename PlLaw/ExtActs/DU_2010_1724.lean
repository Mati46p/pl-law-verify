import PlLaw.Ext

/-! DU/2010/1724: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1724
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/18" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2005/2" => .uchylony
  | "DU/2009/1176" => .obowiazujacy
  | "DU/2009/1361" => .uchylony
  | "DU/2009/1484" => .obowiazujacy
  | "DU/2009/711" => .uchylony
  | "DU/2010/1037" => .obowiazujacy
  | "DU/2010/943" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1176"⟩, ⟨35, "DU/1997/938"⟩, ⟨36, "DU/1997/939"⟩, ⟨46, "DU/2009/1484"⟩, ⟨46, "DU/2010/1037"⟩, ⟨46, "DU/2010/1509"⟩, ⟨46, "DU/2003/535"⟩, ⟨56, "DU/2004/1205"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/711"⟩, ⟨0, "DU/2010/943"⟩, ⟨0, "DU/1995/18"⟩, ⟨35, "DU/2005/2"⟩, ⟨36, "DU/2002/665"⟩, ⟨46, "DU/2009/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1724
