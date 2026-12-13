import PlLaw.Ext

/-! DU/1989/104: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_104
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/808" => .uchylony
  | "DU/1946/30" => .uchylony
  | "DU/1949/293" => .uchylony
  | "DU/1949/335" => .uchylony
  | "DU/1950/401" => .uchylony
  | "DU/1962/89" => .uchylony
  | "DU/1964/276" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1970/134" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/341" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1982/113" => .uchylony
  | "DU/1983/78" => .uchylony
  | "DU/1985/167" => .uchylony
  | "DU/1985/201" => .uchylony
  | "DU/1987/128" => .uchylony
  | "DU/1988/207" => .uchylony
  | "DU/1989/24" => .uchylony
  | "DU/1989/33" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨33, "DU/1964/296"⟩, ⟨168, "DU/1971/115"⟩, ⟨170, "DU/1974/142"⟩, ⟨176, "DU/1950/489"⟩, ⟨176, "DU/1964/276"⟩, ⟨189, "DU/1950/489"⟩, ⟨189, "DU/1964/276"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨168, "DU/1962/89"⟩, ⟨168, "DU/1982/113"⟩, ⟨168, "DU/1985/167"⟩, ⟨169, "DU/1988/207"⟩, ⟨170, "DU/1970/134"⟩, ⟨170, "DU/1972/341"⟩, ⟨170, "DU/1974/282"⟩, ⟨170, "DU/1979/97"⟩, ⟨170, "DU/1983/78"⟩, ⟨171, "DU/1985/201"⟩, ⟨171, "DU/1987/128"⟩, ⟨171, "DU/1989/24"⟩, ⟨171, "DU/1989/33"⟩, ⟨171, "DU/1982/113"⟩, ⟨176, "DU/1932/808"⟩, ⟨176, "DU/1946/30"⟩, ⟨176, "DU/1949/293"⟩, ⟨176, "DU/1949/335"⟩, ⟨176, "DU/1950/401"⟩, ⟨176, "DU/1985/167"⟩, ⟨189, "DU/1932/808"⟩, ⟨189, "DU/1946/30"⟩, ⟨189, "DU/1949/293"⟩, ⟨189, "DU/1949/335"⟩, ⟨189, "DU/1950/401"⟩, ⟨189, "DU/1985/167"⟩, ⟨190, "DU/1949/335"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_104
