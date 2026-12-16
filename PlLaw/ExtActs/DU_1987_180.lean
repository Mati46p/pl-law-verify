import PlLaw.Ext

/-! DU/1987/180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1987_180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/180" => .uchylony
  | "DU/1957/86" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/157" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1972/167" => .uchylony
  | "DU/1972/71" => .uchylony
  | "DU/1972/74" => .uchylony
  | "DU/1972/80" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1981/77" => .uchylony
  | "DU/1981/78" => .uchylony
  | "DU/1981/79" => .uchylony
  | "DU/1981/80" => .uchylony
  | "DU/1981/81" => .uchylony
  | "DU/1982/122" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1984/280" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/169" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1986/70" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1982/230"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1949/180"⟩, ⟨3, "DU/1960/311"⟩, ⟨7, "DU/1962/153"⟩, ⟨10, "DU/1962/157"⟩, ⟨16, "DU/1966/150"⟩, ⟨17, "DU/1980/6"⟩, ⟨18, "DU/1981/124"⟩, ⟨19, "DU/1982/122"⟩, ⟨25, "DU/1982/289"⟩, ⟨26, "DU/1984/96"⟩, ⟨27, "DU/1984/185"⟩, ⟨28, "DU/1984/275"⟩, ⟨42, "DU/1984/280"⟩, ⟨43, "DU/1985/15"⟩, ⟨44, "DU/1985/262"⟩, ⟨51, "DU/1986/70"⟩, ⟨77, "DU/1985/262"⟩, ⟨81, "DU/1957/86"⟩, ⟨82, "DU/1972/71"⟩, ⟨83, "DU/1972/74"⟩, ⟨84, "DU/1972/80"⟩, ⟨85, "DU/1972/167"⟩, ⟨86, "DU/1981/77"⟩, ⟨87, "DU/1981/78"⟩, ⟨88, "DU/1981/79"⟩, ⟨89, "DU/1981/80"⟩, ⟨90, "DU/1981/81"⟩, ⟨90, "DU/1985/169"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1987_180
