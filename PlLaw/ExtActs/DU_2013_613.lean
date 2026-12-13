import PlLaw.Ext

/-! DU/2013/613: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_613
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/2" => .uchylony
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/711" => .uchylony
  | "DU/2010/1536" => .uchylony
  | "DU/2010/276" => .uchylony
  | "DU/2011/397" => .uchylony
  | "DU/2012/1112" => .uchylony
  | "DU/2012/1166" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/330" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/855"⟩, ⟨0, "DU/2012/1166"⟩, ⟨74, "DU/1992/86"⟩, ⟨80, "DU/1994/591"⟩, ⟨112, "DU/1997/938"⟩, ⟨119, "DU/2012/1529"⟩, ⟨119, "DU/2013/355"⟩, ⟨119, "DU/2003/535"⟩, ⟨126, "DU/2009/308"⟩, ⟨143, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨74, "DU/2011/397"⟩, ⟨80, "DU/2013/330"⟩, ⟨81, "DU/2009/711"⟩, ⟨81, "DU/1995/18"⟩, ⟨112, "DU/2005/2"⟩, ⟨116, "DU/2010/276"⟩, ⟨116, "DU/2000/1216"⟩, ⟨119, "DU/2012/1112"⟩, ⟨143, "DU/2010/1536"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_613
