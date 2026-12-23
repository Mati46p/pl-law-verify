import PlLaw.Ext

/-! DU/2021/2141: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2141
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1630" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/478" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/737" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/619"⟩, ⟨0, "DU/2021/1630"⟩, ⟨0, "DU/2018/1668"⟩, ⟨10, "DU/2021/1192"⟩, ⟨10, "DU/2021/2106"⟩, ⟨10, "DU/2020/695"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/478"⟩, ⟨10, "DU/2021/737"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2141
