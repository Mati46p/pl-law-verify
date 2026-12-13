import PlLaw.Ext

/-! DU/2016/2024: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2024
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2016/1888" => .uchylony
  | "DU/2016/1926" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/476" => .uchylony
  | "DU/2016/710" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨89, "DU/2016/1948"⟩, ⟨89, "DU/1995/702"⟩, ⟨90, "DU/1997/926"⟩, ⟨99, "DU/1999/930"⟩, ⟨129, "DU/2016/1926"⟩, ⟨129, "DU/2016/1933"⟩, ⟨129, "DU/2016/1948"⟩, ⟨129, "DU/1991/350"⟩, ⟨129, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/710"⟩, ⟨89, "DU/2016/476"⟩, ⟨90, "DU/2015/613"⟩, ⟨99, "DU/2013/186"⟩, ⟨129, "DU/2012/361"⟩, ⟨129, "DU/2016/1888"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2024
