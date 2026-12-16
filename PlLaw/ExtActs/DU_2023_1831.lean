import PlLaw.Ext

/-! DU/2023/1831: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1831
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2004/2135"⟩, ⟨17, "DU/2017/2217"⟩, ⟨19, "DU/2009/417"⟩, ⟨20, "DU/2017/2217"⟩, ⟨21, "DU/2011/654"⟩, ⟨22, "DU/2011/654"⟩, ⟨24, "DU/2004/2135"⟩, ⟨54, "DU/2004/2135"⟩, ⟨57, "DU/2004/2135"⟩, ⟨79, "DU/2011/654"⟩, ⟨96, "DU/2011/654"⟩, ⟨105, "DU/2011/654"⟩, ⟨118, "DU/2011/654"⟩, ⟨166, "DU/2017/2217"⟩, ⟨167, "DU/2017/2217"⟩, ⟨177, "DU/2011/654"⟩, ⟨245, "DU/2004/2135"⟩, ⟨246, "DU/2004/2135"⟩, ⟨263, "DU/2024/1897"⟩, ⟨264, "DU/2026/160"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1831
