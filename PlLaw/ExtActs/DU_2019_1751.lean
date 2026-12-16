import PlLaw.Ext

/-! DU/2019/1751: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1751
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1018" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨62, "DU/2018/646"⟩, ⟨70, "DU/1997/939"⟩, ⟨86, "DU/1997/926"⟩, ⟨93, "DU/1997/939"⟩, ⟨100, "DU/1999/930"⟩, ⟨103, "DU/2006/1635"⟩, ⟨104, "DU/2019/1018"⟩, ⟨119, "DU/1997/926"⟩, ⟨141, "DU/1997/926"⟩, ⟨156, "DU/1997/926"⟩, ⟨161, "DU/1997/926"⟩, ⟨173, "DU/2009/100"⟩, ⟨175, "DU/1991/350"⟩, ⟨175, "DU/1992/86"⟩, ⟨205, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨177, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1751
