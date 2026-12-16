import PlLaw.Ext

/-! DU/2018/2193: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2193
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨103, "DU/1992/86"⟩, ⟨214, "DU/1997/926"⟩, ⟨343, "DU/1966/151"⟩, ⟨347, "DU/1982/124"⟩, ⟨348, "DU/1982/145"⟩, ⟨349, "DU/1991/91"⟩, ⟨350, "DU/1994/600"⟩, ⟨351, "DU/1999/930"⟩, ⟨355, "DU/1991/350"⟩, ⟨356, "DU/1991/350"⟩, ⟨358, "DU/1996/475"⟩, ⟨359, "DU/2001/509"⟩, ⟨361, "DU/2004/535"⟩, ⟨370, "DU/2016/1947"⟩, ⟨383, "DU/2017/648"⟩, ⟨386, "DU/2017/1089"⟩, ⟨394, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨360, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2193
