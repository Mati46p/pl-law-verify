import PlLaw.Ext

/-! DU/1989/154: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_154
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/808" => .uchylony
  | "DU/1933/162" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1946/17" => .obowiazujacy
  | "DU/1946/30" => .uchylony
  | "DU/1946/389" => .uchylony
  | "DU/1946/394" => .obowiazujacy
  | "DU/1948/250" => .uchylony
  | "DU/1948/434" => .uchylony
  | "DU/1949/293" => .uchylony
  | "DU/1949/335" => .uchylony
  | "DU/1950/327" => .uchylony
  | "DU/1950/401" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1950/98" => .uchylony
  | "DU/1951/2" => .uchylony
  | "DU/1951/28" => .obowiazujacy
  | "DU/1952/172" => .uchylony
  | "DU/1955/67" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1957/6" => .uchylony
  | "DU/1958/224" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/297" => .obowiazujacy
  | "DU/1962/89" => .uchylony
  | "DU/1964/276" => .obowiazujacy
  | "DU/1965/101" => .uchylony
  | "DU/1969/94" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1969/96" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/298" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1982/113" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/167" => .uchylony
  | "DU/1985/201" => .uchylony
  | "DU/1985/202" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1986/180" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/128" => .uchylony
  | "DU/1987/83" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/207" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1989/74" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨330, "DU/1950/87"⟩, ⟨330, "DU/1950/111"⟩, ⟨354, "DU/1945/279"⟩, ⟨356, "DU/1946/17"⟩, ⟨356, "DU/1946/394"⟩, ⟨428, "DU/1971/115"⟩, ⟨430, "DU/1951/28"⟩, ⟨430, "DU/1960/297"⟩, ⟨434, "DU/1959/62"⟩, ⟨441, "DU/1971/115"⟩, ⟨441, "DU/1989/104"⟩, ⟨445, "DU/1989/104"⟩, ⟨449, "DU/1982/125"⟩, ⟨449, "DU/1983/203"⟩, ⟨449, "DU/1985/100"⟩, ⟨450, "DU/1982/124"⟩, ⟨450, "DU/1983/203"⟩, ⟨450, "DU/1985/100"⟩, ⟨450, "DU/1987/123"⟩, ⟨450, "DU/1988/135"⟩, ⟨451, "DU/1989/104"⟩, ⟨453, "DU/1988/132"⟩, ⟨460, "DU/1950/489"⟩, ⟨460, "DU/1964/276"⟩, ⟨460, "DU/1989/104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨330, "DU/1969/95"⟩, ⟨331, "DU/1952/172"⟩, ⟨331, "DU/1957/3"⟩, ⟨346, "DU/1950/98"⟩, ⟨356, "DU/1946/389"⟩, ⟨356, "DU/1958/224"⟩, ⟨356, "DU/1969/95"⟩, ⟨421, "DU/1957/6"⟩, ⟨428, "DU/1933/162"⟩, ⟨428, "DU/1948/250"⟩, ⟨429, "DU/1948/434"⟩, ⟨429, "DU/1950/327"⟩, ⟨429, "DU/1951/2"⟩, ⟨429, "DU/1955/67"⟩, ⟨434, "DU/1972/298"⟩, ⟨441, "DU/1962/89"⟩, ⟨441, "DU/1982/113"⟩, ⟨441, "DU/1985/167"⟩, ⟨444, "DU/1985/202"⟩, ⟨444, "DU/1987/128"⟩, ⟨444, "DU/1965/101"⟩, ⟨445, "DU/1988/207"⟩, ⟨449, "DU/1969/94"⟩, ⟨449, "DU/1974/157"⟩, ⟨449, "DU/1979/97"⟩, ⟨449, "DU/1982/271"⟩, ⟨449, "DU/1982/273"⟩, ⟨449, "DU/1983/35"⟩, ⟨449, "DU/1985/15"⟩, ⟨449, "DU/1987/83"⟩, ⟨450, "DU/1969/96"⟩, ⟨450, "DU/1982/273"⟩, ⟨450, "DU/1985/138"⟩, ⟨451, "DU/1985/201"⟩, ⟨451, "DU/1987/128"⟩, ⟨451, "DU/1989/24"⟩, ⟨451, "DU/1989/33"⟩, ⟨451, "DU/1982/113"⟩, ⟨452, "DU/1989/74"⟩, ⟨452, "DU/1985/99"⟩, ⟨453, "DU/1986/180"⟩, ⟨459, "DU/1957/6"⟩, ⟨460, "DU/1932/808"⟩, ⟨460, "DU/1946/30"⟩, ⟨460, "DU/1949/293"⟩, ⟨460, "DU/1949/335"⟩, ⟨460, "DU/1950/401"⟩, ⟨460, "DU/1985/167"⟩, ⟨461, "DU/1949/335"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_154
