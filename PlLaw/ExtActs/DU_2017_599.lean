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
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/2011/657"⟩, ⟨99, "DU/2022/2705"⟩, ⟨99, "DU/2011/1039"⟩, ⟨317, "DU/1974/141"⟩, ⟨392, "DU/1960/168"⟩, ⟨399, "DU/1974/141"⟩, ⟨436, "DU/1974/141"⟩, ⟨593, "DU/2018/1668"⟩, ⟨594, "DU/2009/419"⟩, ⟨660, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨603, "DU/1991/408"⟩, ⟨604, "DU/1991/408"⟩, ⟨606, "DU/1991/408"⟩, ⟨607, "DU/1991/408"⟩, ⟨610, "DU/1991/408"⟩, ⟨612, "DU/1991/408"⟩, ⟨615, "DU/1991/408"⟩, ⟨616, "DU/1991/408"⟩, ⟨618, "DU/1991/408"⟩, ⟨638, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_599
