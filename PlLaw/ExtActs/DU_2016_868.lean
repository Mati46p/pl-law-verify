import PlLaw.Ext

/-! DU/2016/868: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_868
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1951/28"⟩, ⟨31, "DU/1974/141"⟩, ⟨40, "DU/1974/141"⟩, ⟨55, "DU/2018/647"⟩, ⟨57, "DU/1974/141"⟩, ⟨68, "DU/1974/141"⟩, ⟨69, "DU/1974/141"⟩, ⟨85, "DU/1964/93"⟩, ⟨88, "DU/1974/141"⟩, ⟨93, "DU/1974/141"⟩, ⟨116, "DU/2018/646"⟩, ⟨121, "DU/1998/887"⟩, ⟨126, "DU/2018/647"⟩, ⟨128, "DU/1974/141"⟩, ⟨148, "DU/2018/646"⟩, ⟨161, "DU/2007/589"⟩, ⟨201, "DU/2009/1240"⟩, ⟨220, "DU/2018/647"⟩, ⟨228, "DU/2018/647"⟩, ⟨229, "DU/1974/141"⟩, ⟨234, "DU/1974/141"⟩, ⟨250, "DU/2025/621"⟩, ⟨261, "DU/2018/646"⟩, ⟨266, "DU/2001/1148"⟩, ⟨275, "DU/2025/621"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_868
