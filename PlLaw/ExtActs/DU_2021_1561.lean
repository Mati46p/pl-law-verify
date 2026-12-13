import PlLaw.Ext

/-! DU/2021/1561: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1561
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1464" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2243" => .uchylony
  | "DU/2020/735" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/11"⟩, ⟨0, "DU/2021/234"⟩, ⟨0, "DU/2021/815"⟩, ⟨0, "DU/2021/1551"⟩, ⟨0, "DU/1997/741"⟩, ⟨58, "DU/1991/464"⟩, ⟨61, "DU/2009/206"⟩, ⟨67, "DU/2021/159"⟩, ⟨67, "DU/2021/255"⟩, ⟨67, "DU/2021/1551"⟩, ⟨67, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1990"⟩, ⟨58, "DU/2020/2243"⟩, ⟨61, "DU/2019/1464"⟩, ⟨67, "DU/2020/735"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1561
