import PlLaw.Ext

/-! DU/2017/599: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_599
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/2011/657"⟩, ⟨102, "DU/2022/2705"⟩, ⟨102, "DU/2011/1039"⟩, ⟨327, "DU/1974/141"⟩, ⟨402, "DU/1960/168"⟩, ⟨409, "DU/1974/141"⟩, ⟨446, "DU/1974/141"⟩, ⟨603, "DU/2018/1668"⟩, ⟨604, "DU/2009/419"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨613, "DU/1991/408"⟩, ⟨614, "DU/1991/408"⟩, ⟨615, "DU/1991/408"⟩, ⟨616, "DU/1991/408"⟩, ⟨617, "DU/1991/408"⟩, ⟨620, "DU/1991/408"⟩, ⟨622, "DU/1991/408"⟩, ⟨625, "DU/1991/408"⟩, ⟨626, "DU/1991/408"⟩, ⟨628, "DU/1991/408"⟩, ⟨648, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_599
