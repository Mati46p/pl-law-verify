import PlLaw.Ext

/-! DU/2024/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2023/1015" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/685" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/295"⟩, ⟨0, "DU/2023/1598"⟩, ⟨0, "DU/1994/591"⟩, ⟨7, "DU/2023/825"⟩, ⟨7, "DU/2023/1705"⟩, ⟨7, "DU/1997/769"⟩, ⟨16, "DU/2023/1723"⟩, ⟨16, "DU/2023/1843"⟩, ⟨16, "DU/2017/1089"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/120"⟩, ⟨7, "DU/2023/685"⟩, ⟨16, "DU/2023/1015"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_619
