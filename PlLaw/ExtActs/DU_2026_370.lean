import PlLaw.Ext

/-! DU/2026/370: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_370
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨18, "DU/1982/124"⟩, ⟨25, "DU/1982/145"⟩, ⟨32, "DU/1991/91"⟩, ⟨35, "DU/2009/157"⟩, ⟨40, "DU/2016/177"⟩, ⟨41, "DU/2016/2261"⟩, ⟨44, "DU/2018/1668"⟩, ⟨50, "DU/1982/124"⟩, ⟨50, "DU/2016/177"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_370
