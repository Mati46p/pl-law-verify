import PlLaw.Ext

/-! DU/1989/107: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_107
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/26" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1984/183" => .uchylony
  | "DU/1985/162" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/124" => .uchylony
  | "DU/1987/201" => .uchylony
  | "DU/1988/134" => .uchylony
  | "DU/1989/57" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1985/85"⟩, ⟨0, "DU/1986/201"⟩, ⟨62, "DU/1974/141"⟩, ⟨63, "DU/1974/141"⟩, ⟨65, "DU/1986/228"⟩, ⟨65, "DU/1987/123"⟩, ⟨65, "DU/1987/186"⟩, ⟨65, "DU/1960/168"⟩, ⟨66, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1975/91"⟩, ⟨0, "DU/1981/23"⟩, ⟨0, "DU/1985/162"⟩, ⟨0, "DU/1987/124"⟩, ⟨0, "DU/1988/134"⟩, ⟨65, "DU/1980/26"⟩, ⟨65, "DU/1980/111"⟩, ⟨65, "DU/1982/55"⟩, ⟨65, "DU/1982/289"⟩, ⟨65, "DU/1983/185"⟩, ⟨65, "DU/1984/183"⟩, ⟨66, "DU/1987/201"⟩, ⟨66, "DU/1989/57"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_107
