import PlLaw.Ext

/-! DU/2015/1166: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1166
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2013/1443" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2014/109" => .uchylony
  | "DU/2014/1866" => .uchylony
  | "DU/2014/851" => .uchylony
  | "DU/2015/128" => .uchylony
  | "DU/2015/233" => .uchylony
  | "DU/2015/559" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1252"⟩, ⟨30, "DU/1982/210"⟩, ⟨31, "DU/1992/86"⟩, ⟨34, "DU/1994/591"⟩, ⟨35, "DU/2015/978"⟩, ⟨38, "DU/2015/559"⟩, ⟨38, "DU/2015/978"⟩, ⟨38, "DU/1997/939"⟩, ⟨43, "DU/2015/978"⟩, ⟨43, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/109"⟩, ⟨30, "DU/2013/1443"⟩, ⟨31, "DU/2014/851"⟩, ⟨34, "DU/2013/330"⟩, ⟨35, "DU/2014/1866"⟩, ⟨35, "DU/1995/18"⟩, ⟨38, "DU/2015/128"⟩, ⟨43, "DU/2015/233"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1166
