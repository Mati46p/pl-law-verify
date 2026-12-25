import PlLaw.Ext

/-! DU/2010/618: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_618
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2025/1017" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2025/1017"⟩, ⟨21, "DU/2018/1668"⟩, ⟨46, "DU/2009/1240"⟩, ⟨51, "DU/2009/1240"⟩, ⟨66, "DU/2010/619"⟩, ⟨70, "DU/2018/1668"⟩, ⟨101, "DU/1996/561"⟩, ⟨104, "DU/1974/141"⟩, ⟨120, "DU/2003/535"⟩, ⟨128, "DU/1997/741"⟩, ⟨132, "DU/2016/2259"⟩, ⟨133, "DU/1981/122"⟩, ⟨154, "DU/2018/1668"⟩, ⟨171, "DU/1994/163"⟩, ⟨187, "DU/2021/2333"⟩, ⟨263, "DU/1974/141"⟩, ⟨288, "DU/2016/64"⟩, ⟨289, "DU/2016/64"⟩, ⟨290, "DU/2016/64"⟩, ⟨323, "DU/1974/141"⟩, ⟨338, "DU/2018/1668"⟩, ⟨366, "DU/1996/492"⟩, ⟨441, "DU/1994/83"⟩, ⟨453, "DU/1994/83"⟩, ⟨454, "DU/2010/619"⟩, ⟨480, "DU/1982/214"⟩, ⟨527, "DU/2010/619"⟩, ⟨556, "DU/1964/296"⟩, ⟨584, "DU/1974/141"⟩, ⟨590, "DU/1974/141"⟩, ⟨591, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_618
