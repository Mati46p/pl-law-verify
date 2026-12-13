import PlLaw.Ext

/-! DU/1985/100: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_100
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/180" => .uchylony
  | "DU/1959/226" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1964/40" => .uchylony
  | "DU/1967/55" => .uchylony
  | "DU/1968/64" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1969/98" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/117" => .uchylony
  | "DU/1974/316" => .uchylony
  | "DU/1975/183" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/243" => .uchylony
  | "DU/1982/271" => .uchylony
  | "DU/1984/103" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/1971/114"⟩, ⟨95, "DU/1971/114"⟩, ⟨98, "DU/1971/114"⟩, ⟨99, "DU/1982/230"⟩, ⟨99, "DU/1985/91"⟩, ⟨99, "DU/1971/114"⟩, ⟨111, "DU/1982/125"⟩, ⟨111, "DU/1982/145"⟩, ⟨111, "DU/1982/214"⟩, ⟨111, "DU/1985/85"⟩, ⟨114, "DU/1980/18"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/1969/95"⟩, ⟨31, "DU/1982/271"⟩, ⟨42, "DU/1982/243"⟩, ⟨42, "DU/1981/124"⟩, ⟨99, "DU/1949/180"⟩, ⟨99, "DU/1959/226"⟩, ⟨99, "DU/1961/43"⟩, ⟨99, "DU/1968/64"⟩, ⟨99, "DU/1981/124"⟩, ⟨105, "DU/1971/117"⟩, ⟨106, "DU/1984/103"⟩, ⟨111, "DU/1964/40"⟩, ⟨111, "DU/1967/55"⟩, ⟨111, "DU/1969/98"⟩, ⟨111, "DU/1974/316"⟩, ⟨111, "DU/1975/91"⟩, ⟨111, "DU/1975/183"⟩, ⟨111, "DU/1982/228"⟩, ⟨115, "DU/1982/243"⟩, ⟨115, "DU/1981/124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_100
