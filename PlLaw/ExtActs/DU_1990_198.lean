import PlLaw.Ext

/-! DU/1990/198: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_198
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1923/726" => .uchylony
  | "DU/1933/162" => .uchylony
  | "DU/1939/419" => .uchylony
  | "DU/1948/434" => .uchylony
  | "DU/1949/297" => .uchylony
  | "DU/1959/166" => .uchylony
  | "DU/1959/226" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1961/160" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1963/169" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/150" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1968/63" => .uchylony
  | "DU/1969/96" => .uchylony
  | "DU/1969/98" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/283" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1975/106" => .uchylony
  | "DU/1976/121" => .uchylony
  | "DU/1979/46" => .uchylony
  | "DU/1979/7" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/111" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/268" => .uchylony
  | "DU/1982/271" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/79" => .uchylony
  | "DU/1982/81" => .obowiazujacy
  | "DU/1984/129" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/96" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/98" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/124" => .uchylony
  | "DU/1987/166" => .uchylony
  | "DU/1987/19" => .uchylony
  | "DU/1989/54" => .uchylony
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/88" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1959/62"⟩, ⟨21, "DU/1963/169"⟩, ⟨76, "DU/1981/58"⟩, ⟨82, "DU/1982/19"⟩, ⟨93, "DU/1982/230"⟩, ⟨136, "DU/1984/268"⟩, ⟨143, "DU/1985/60"⟩, ⟨167, "DU/1964/93"⟩, ⟨189, "DU/1985/60"⟩, ⟨206, "DU/1964/59"⟩, ⟨217, "DU/1964/296"⟩, ⟨268, "DU/1982/81"⟩, ⟨276, "DU/1985/60"⟩, ⟨314, "DU/1964/93"⟩, ⟨317, "DU/1964/296"⟩, ⟨320, "DU/1966/151"⟩, ⟨330, "DU/1974/142"⟩, ⟨384, "DU/1982/230"⟩, ⟨404, "DU/1985/60"⟩, ⟨426, "DU/1987/123"⟩, ⟨427, "DU/1990/36"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1959/226"⟩, ⟨12, "DU/1961/160"⟩, ⟨13, "DU/1962/48"⟩, ⟨27, "DU/1963/279"⟩, ⟨29, "DU/1966/150"⟩, ⟨33, "DU/1968/63"⟩, ⟨39, "DU/1973/283"⟩, ⟨45, "DU/1974/84"⟩, ⟨64, "DU/1974/230"⟩, ⟨69, "DU/1979/7"⟩, ⟨70, "DU/1980/6"⟩, ⟨83, "DU/1982/52"⟩, ⟨84, "DU/1982/79"⟩, ⟨90, "DU/1982/111"⟩, ⟨96, "DU/1984/129"⟩, ⟨109, "DU/1984/181"⟩, ⟨120, "DU/1984/185"⟩, ⟨137, "DU/1985/50"⟩, ⟨156, "DU/1985/99"⟩, ⟨170, "DU/1987/19"⟩, ⟨171, "DU/1987/124"⟩, ⟨172, "DU/1989/54"⟩, ⟨180, "DU/1959/166"⟩, ⟨181, "DU/1966/150"⟩, ⟨184, "DU/1979/46"⟩, ⟨187, "DU/1980/6"⟩, ⟨188, "DU/1982/79"⟩, ⟨192, "DU/1985/99"⟩, ⟨205, "DU/1962/48"⟩, ⟨242, "DU/1969/96"⟩, ⟨243, "DU/1969/98"⟩, ⟨244, "DU/1972/341"⟩, ⟨245, "DU/1974/85"⟩, ⟨249, "DU/1974/230"⟩, ⟨253, "DU/1976/121"⟩, ⟨256, "DU/1982/79"⟩, ⟨269, "DU/1982/268"⟩, ⟨275, "DU/1985/15"⟩, ⟨277, "DU/1986/180"⟩, ⟨278, "DU/1987/166"⟩, ⟨284, "DU/1963/279"⟩, ⟨285, "DU/1980/6"⟩, ⟨296, "DU/1923/726"⟩, ⟨299, "DU/1933/162"⟩, ⟨302, "DU/1939/419"⟩, ⟨303, "DU/1948/434"⟩, ⟨304, "DU/1949/297"⟩, ⟨329, "DU/1968/63"⟩, ⟨331, "DU/1974/230"⟩, ⟨341, "DU/1975/106"⟩, ⟨364, "DU/1980/6"⟩, ⟨378, "DU/1980/111"⟩, ⟨379, "DU/1982/52"⟩, ⟨387, "DU/1982/271"⟩, ⟨390, "DU/1984/96"⟩, ⟨393, "DU/1984/129"⟩, ⟨396, "DU/1984/185"⟩, ⟨400, "DU/1985/50"⟩, ⟨417, "DU/1985/98"⟩, ⟨418, "DU/1985/137"⟩, ⟨422, "DU/1985/262"⟩, ⟨423, "DU/1986/180"⟩, ⟨430, "DU/1990/88"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_198
