import PlLaw.Ext

/-! DU/2023/511: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_511
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2022/2360" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/884" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/82" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/848"⟩, ⟨25, "DU/2022/2707"⟩, ⟨25, "DU/2023/180"⟩, ⟨25, "DU/2023/326"⟩, ⟨25, "DU/1997/926"⟩, ⟨29, "DU/2022/2640"⟩, ⟨29, "DU/2011/1175"⟩, ⟨30, "DU/2011/1175"⟩, ⟨32, "DU/2022/2164"⟩, ⟨32, "DU/2010/675"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/82"⟩, ⟨25, "DU/2022/2651"⟩, ⟨29, "DU/2022/2360"⟩, ⟨32, "DU/2022/884"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_511
