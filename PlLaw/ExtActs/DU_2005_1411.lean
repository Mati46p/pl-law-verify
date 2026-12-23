import PlLaw.Ext

/-! DU/2005/1411: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1411
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1960/168"⟩, ⟨36, "DU/2011/654"⟩, ⟨77, "DU/1997/152"⟩, ⟨93, "DU/2010/618"⟩, ⟨123, "DU/1997/152"⟩, ⟨152, "DU/2011/657"⟩, ⟨163, "DU/1997/152"⟩, ⟨166, "DU/1997/152"⟩, ⟨364, "DU/1964/93"⟩, ⟨562, "DU/2008/1570"⟩, ⟨643, "DU/2008/1570"⟩, ⟨651, "DU/2010/618"⟩, ⟨677, "DU/2022/2280"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨345, "DU/1997/883"⟩, ⟨881, "DU/1995/682"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1411
