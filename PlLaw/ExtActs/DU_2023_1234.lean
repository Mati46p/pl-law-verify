import PlLaw.Ext

/-! DU/2023/1234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2005/565"⟩, ⟨23, "DU/2005/565"⟩, ⟨25, "DU/2005/565"⟩, ⟨40, "DU/2005/565"⟩, ⟨42, "DU/2005/565"⟩, ⟨50, "DU/2005/565"⟩, ⟨59, "DU/2005/565"⟩, ⟨68, "DU/1991/425"⟩, ⟨69, "DU/2018/1668"⟩, ⟨184, "DU/2005/565"⟩, ⟨212, "DU/2005/565"⟩, ⟨245, "DU/1997/602"⟩, ⟨316, "DU/2017/59"⟩, ⟨320, "DU/1991/425"⟩, ⟨373, "DU/2018/1560"⟩, ⟨376, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1234
