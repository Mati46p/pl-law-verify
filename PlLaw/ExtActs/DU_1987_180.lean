import PlLaw.Ext

/-! DU/1987/180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1987_180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/180" => .uchylony
  | "DU/1952/327" => .uchylony
  | "DU/1955/70" => .uchylony
  | "DU/1956/115" => .uchylony
  | "DU/1957/86" => .uchylony
  | "DU/1958/137" => .uchylony
  | "DU/1960/164" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1961/48" => .uchylony
  | "DU/1962/150" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/157" => .uchylony
  | "DU/1964/49" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1970/76" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/167" => .uchylony
  | "DU/1972/71" => .uchylony
  | "DU/1972/74" => .uchylony
  | "DU/1972/80" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1976/68" => .uchylony
  | "DU/1976/70" => .uchylony
  | "DU/1978/12" => .uchylony
  | "DU/1979/7" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1981/76" => .uchylony
  | "DU/1981/77" => .uchylony
  | "DU/1981/78" => .uchylony
  | "DU/1981/79" => .uchylony
  | "DU/1981/80" => .uchylony
  | "DU/1981/81" => .uchylony
  | "DU/1982/122" => .uchylony
  | "DU/1982/123" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/243" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1983/200" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1984/275" => .uchylony
  | "DU/1984/280" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/15" => .uchylony
  | "DU/1985/169" => .uchylony
  | "DU/1985/17" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1985/66" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1986/226" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1987/18" => .uchylony
  | "DU/1987/84" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1971/115"⟩, ⟨5, "DU/1974/142"⟩, ⟨9, "DU/1984/272"⟩, ⟨23, "DU/1985/100"⟩, ⟨24, "DU/1982/269"⟩, ⟨29, "DU/1982/230"⟩, ⟨29, "DU/1984/184"⟩, ⟨38, "DU/1986/226"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1949/180"⟩, ⟨3, "DU/1978/12"⟩, ⟨3, "DU/1984/186"⟩, ⟨4, "DU/1956/115"⟩, ⟨4, "DU/1983/200"⟩, ⟨5, "DU/1970/76"⟩, ⟨5, "DU/1982/54"⟩, ⟨5, "DU/1960/311"⟩, ⟨9, "DU/1962/153"⟩, ⟨12, "DU/1962/157"⟩, ⟨12, "DU/1985/17"⟩, ⟨18, "DU/1966/150"⟩, ⟨19, "DU/1980/6"⟩, ⟨19, "DU/1983/201"⟩, ⟨23, "DU/1982/243"⟩, ⟨23, "DU/1981/124"⟩, ⟨24, "DU/1982/122"⟩, ⟨24, "DU/1986/202"⟩, ⟨24, "DU/1987/84"⟩, ⟨32, "DU/1982/289"⟩, ⟨32, "DU/1985/50"⟩, ⟨32, "DU/1987/18"⟩, ⟨37, "DU/1984/96"⟩, ⟨38, "DU/1984/185"⟩, ⟨39, "DU/1984/275"⟩, ⟨53, "DU/1984/280"⟩, ⟨57, "DU/1985/15"⟩, ⟨57, "DU/1985/66"⟩, ⟨61, "DU/1985/262"⟩, ⟨68, "DU/1986/70"⟩, ⟨79, "DU/1985/262"⟩, ⟨81, "DU/1952/327"⟩, ⟨82, "DU/1955/70"⟩, ⟨82, "DU/1961/48"⟩, ⟨83, "DU/1957/86"⟩, ⟨83, "DU/1958/137"⟩, ⟨83, "DU/1960/164"⟩, ⟨83, "DU/1962/150"⟩, ⟨83, "DU/1962/153"⟩, ⟨83, "DU/1964/49"⟩, ⟨83, "DU/1976/68"⟩, ⟨83, "DU/1976/70"⟩, ⟨83, "DU/1981/76"⟩, ⟨84, "DU/1972/71"⟩, ⟨85, "DU/1972/74"⟩, ⟨85, "DU/1979/7"⟩, ⟨86, "DU/1972/80"⟩, ⟨87, "DU/1972/167"⟩, ⟨87, "DU/1982/123"⟩, ⟨88, "DU/1981/77"⟩, ⟨89, "DU/1981/78"⟩, ⟨90, "DU/1981/79"⟩, ⟨91, "DU/1981/80"⟩, ⟨92, "DU/1981/81"⟩, ⟨93, "DU/1985/169"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1987_180
