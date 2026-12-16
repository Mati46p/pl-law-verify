import PlLaw.Ext

/-! DU/2005/114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/497" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2009/1240"⟩, ⟨2, "DU/1997/926"⟩, ⟨2, "DU/1991/350"⟩, ⟨142, "DU/1994/591"⟩, ⟨190, "DU/1994/163"⟩, ⟨543, "DU/2005/565"⟩, ⟨966, "DU/1990/95"⟩, ⟨1044, "DU/2020/2320"⟩, ⟨1051, "DU/2012/1529"⟩, ⟨1052, "DU/2020/2320"⟩, ⟨1064, "DU/2012/1529"⟩, ⟨1070, "DU/2020/2320"⟩, ⟨1071, "DU/2020/2320"⟩, ⟨1094, "DU/2012/1529"⟩, ⟨1099, "DU/2012/1529"⟩, ⟨1246, "DU/2025/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1230, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_114
