import PlLaw.Ext

/-! DU/2026/734: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_734
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2022/2754" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2754"⟩, ⟨6, "DU/2025/620"⟩, ⟨6, "DU/2018/647"⟩, ⟨7, "DU/2025/620"⟩, ⟨7, "DU/2005/565"⟩, ⟨8, "DU/2018/647"⟩, ⟨8, "DU/1997/769"⟩, ⟨9, "DU/2018/647"⟩, ⟨63, "DU/1998/887"⟩, ⟨66, "DU/2018/647"⟩, ⟨66, "DU/2022/2754"⟩, ⟨67, "DU/2025/620"⟩, ⟨70, "DU/2025/621"⟩, ⟨79, "DU/1998/887"⟩, ⟨79, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_734
