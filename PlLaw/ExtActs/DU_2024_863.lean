import PlLaw.Ext

/-! DU/2024/863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/615" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/296" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/776" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨14, "DU/1964/296"⟩, ⟨15, "DU/2024/232"⟩, ⟨15, "DU/2024/854"⟩, ⟨15, "DU/2024/858"⟩, ⟨15, "DU/2024/859"⟩, ⟨15, "DU/2024/863"⟩, ⟨15, "DU/1991/350"⟩, ⟨15, "DU/1998/887"⟩, ⟨15, "DU/2018/2192"⟩, ⟨16, "DU/1998/930"⟩, ⟨17, "DU/2024/742"⟩, ⟨17, "DU/2024/858"⟩, ⟨20, "DU/2016/1947"⟩, ⟨21, "DU/2018/2192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/497"⟩, ⟨14, "DU/2023/1550"⟩, ⟨15, "DU/2024/226"⟩, ⟨15, "DU/2024/296"⟩, ⟨16, "DU/2024/776"⟩, ⟨17, "DU/2024/475"⟩, ⟨17, "DU/2004/1001"⟩, ⟨20, "DU/2023/615"⟩, ⟨21, "DU/2024/296"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_863
