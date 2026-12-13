import PlLaw.Ext

/-! DU/2015/1923: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1923
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/104" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/631" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1314" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2015/1142" => .uchylony
  | "DU/2015/1393" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/613" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/104"⟩, ⟨33, "DU/1994/83"⟩, ⟨36, "DU/1995/702"⟩, ⟨37, "DU/2015/1893"⟩, ⟨37, "DU/1997/769"⟩, ⟨41, "DU/1997/926"⟩, ⟨45, "DU/2011/112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1393"⟩, ⟨33, "DU/2006/631"⟩, ⟨36, "DU/2012/1314"⟩, ⟨37, "DU/2015/1142"⟩, ⟨41, "DU/2015/613"⟩, ⟨44, "DU/2012/572"⟩, ⟨44, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1923
