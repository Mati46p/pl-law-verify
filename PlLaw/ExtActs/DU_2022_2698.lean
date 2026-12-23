import PlLaw.Ext

/-! DU/2022/2698: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2698
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/555" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1657" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2280"⟩, ⟨0, "DU/2022/2674"⟩, ⟨0, "DU/2022/1933"⟩, ⟨0, "DU/2022/2042"⟩, ⟨0, "DU/2008/1570"⟩, ⟨0, "DU/2012/1529"⟩, ⟨5, "DU/2022/1855"⟩, ⟨5, "DU/2022/2582"⟩, ⟨5, "DU/2022/2600"⟩, ⟨5, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1657"⟩, ⟨0, "DU/2022/896"⟩, ⟨5, "DU/2022/1375"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2698
