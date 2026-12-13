import PlLaw.Ext

/-! DU/2024/1562: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1562
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1121" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/145" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/737" => .uchylony
  | "DU/2024/754" => .uchylony
  | "DU/2024/812" => .uchylony
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2024/1248"⟩, ⟨0, "DU/2024/1473"⟩, ⟨0, "DU/1990/179"⟩, ⟨18, "DU/2001/1198"⟩, ⟨43, "DU/2024/1089"⟩, ⟨43, "DU/2024/1222"⟩, ⟨43, "DU/2024/1248"⟩, ⟨43, "DU/2024/1473"⟩, ⟨43, "DU/1990/462"⟩, ⟨60, "DU/2024/1243"⟩, ⟨60, "DU/1994/214"⟩, ⟨63, "DU/2024/1222"⟩, ⟨63, "DU/2002/676"⟩, ⟨64, "DU/2024/854"⟩, ⟨64, "DU/2017/59"⟩, ⟨96, "DU/2017/2203"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/145"⟩, ⟨0, "DU/2024/1006"⟩, ⟨43, "DU/2024/915"⟩, ⟨60, "DU/2024/1121"⟩, ⟨63, "DU/2024/812"⟩, ⟨64, "DU/2024/737"⟩, ⟨96, "DU/2024/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1562
