import PlLaw.Ext

/-! DU/2021/2427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/722" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2313" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2349" => .obowiazujacy
  | "DU/2021/408" => .uchylony
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨152, "DU/2021/1927"⟩, ⟨152, "DU/2021/2105"⟩, ⟨152, "DU/2021/2106"⟩, ⟨152, "DU/2021/2269"⟩, ⟨152, "DU/1992/86"⟩, ⟨156, "DU/2021/802"⟩, ⟨156, "DU/2021/1005"⟩, ⟨156, "DU/2021/1595"⟩, ⟨156, "DU/2021/2328"⟩, ⟨156, "DU/1994/627"⟩, ⟨161, "DU/2021/694"⟩, ⟨161, "DU/2021/2105"⟩, ⟨161, "DU/1999/930"⟩, ⟨164, "DU/2004/535"⟩, ⟨168, "DU/2021/694"⟩, ⟨168, "DU/2021/1642"⟩, ⟨168, "DU/2021/2313"⟩, ⟨171, "DU/2021/2133"⟩, ⟨172, "DU/2021/1927"⟩, ⟨175, "DU/2021/2105"⟩, ⟨175, "DU/2021/2349"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/722"⟩, ⟨152, "DU/2021/1800"⟩, ⟨156, "DU/2020/2268"⟩, ⟨161, "DU/2021/408"⟩, ⟨164, "DU/2021/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2427
