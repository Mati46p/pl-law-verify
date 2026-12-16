import PlLaw.Ext

/-! DU/1994/473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1317" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/765" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1846"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1994/473"⟩, ⟨1, "DU/2022/1846"⟩, ⟨7, "DU/2022/1846"⟩, ⟨7, "DU/1981/122"⟩, ⟨8, "DU/2000/136"⟩, ⟨8, "DU/2002/556"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/765"⟩, ⟨7, "DU/2021/1317"⟩, ⟨8, "DU/1990/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_473
