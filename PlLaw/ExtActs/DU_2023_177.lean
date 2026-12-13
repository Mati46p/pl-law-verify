import PlLaw.Ext

/-! DU/2023/177: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_177
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2022/1110" => .uchylony
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1688" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2022/2254"⟩, ⟨0, "DU/2001/44"⟩, ⟨4, "DU/2016/1947"⟩, ⟨24, "DU/1997/679"⟩, ⟨26, "DU/2022/1700"⟩, ⟨26, "DU/2022/2140"⟩, ⟨26, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1688"⟩, ⟨4, "DU/2022/813"⟩, ⟨24, "DU/2022/1110"⟩, ⟨26, "DU/2022/1510"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_177
