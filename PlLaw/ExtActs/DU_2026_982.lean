import PlLaw.Ext

/-! DU/2026/982: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_982
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2025/1676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨13, "DU/1997/602"⟩, ⟨13, "DU/2017/59"⟩, ⟨13, "DU/2023/1123"⟩, ⟨14, "DU/1997/602"⟩, ⟨19, "DU/2001/627"⟩, ⟨20, "DU/2001/1371"⟩, ⟨22, "DU/2011/151"⟩, ⟨36, "DU/2017/59"⟩, ⟨37, "DU/2011/151"⟩, ⟨38, "DU/2011/151"⟩, ⟨39, "DU/2021/1997"⟩, ⟨44, "DU/2022/1768"⟩, ⟨45, "DU/2023/1123"⟩, ⟨46, "DU/2025/1676"⟩, ⟨51, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_982
