import PlLaw.Ext

/-! DU/1971/115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1971_115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1937/224" => .uchylony
  | "DU/1957/171" => .uchylony
  | "DU/1958/136" => .uchylony
  | "DU/1958/152" => .uchylony
  | "DU/1958/224" => .uchylony
  | "DU/1959/167" => .uchylony
  | "DU/1959/434" => .uchylony
  | "DU/1959/59" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/120" => .uchylony
  | "DU/1960/166" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1960/72" => .uchylony
  | "DU/1961/160" => .uchylony
  | "DU/1961/164" => .uchylony
  | "DU/1961/295" => .uchylony
  | "DU/1961/38" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1961/46" => .uchylony
  | "DU/1961/48" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/158" => .uchylony
  | "DU/1962/89" => .uchylony
  | "DU/1962/90" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1966/147" => .uchylony
  | "DU/1966/149" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨2, "DU/1971/114"⟩, ⟨34, "DU/1971/114"⟩, ⟨52, "DU/1971/114"⟩, ⟨55, "DU/1959/62"⟩, ⟨62, "DU/1971/114"⟩, ⟨64, "DU/1971/114"⟩, ⟨65, "DU/1971/114"⟩, ⟨66, "DU/1971/114"⟩, ⟨70, "DU/1971/114"⟩, ⟨71, "DU/1971/114"⟩, ⟨72, "DU/1971/114"⟩, ⟨73, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1937/224"⟩, ⟨9, "DU/1957/171"⟩, ⟨10, "DU/1958/152"⟩, ⟨11, "DU/1966/149"⟩, ⟨16, "DU/1933/162"⟩, ⟨21, "DU/1958/224"⟩, ⟨22, "DU/1959/167"⟩, ⟨23, "DU/1959/434"⟩, ⟨24, "DU/1960/120"⟩, ⟨25, "DU/1960/166"⟩, ⟨26, "DU/1961/48"⟩, ⟨27, "DU/1961/160"⟩, ⟨28, "DU/1961/295"⟩, ⟨29, "DU/1962/89"⟩, ⟨30, "DU/1962/90"⟩, ⟨31, "DU/1962/158"⟩, ⟨32, "DU/1963/279"⟩, ⟨33, "DU/1970/245"⟩, ⟨38, "DU/1958/136"⟩, ⟨39, "DU/1959/167"⟩, ⟨40, "DU/1960/311"⟩, ⟨41, "DU/1961/164"⟩, ⟨42, "DU/1963/279"⟩, ⟨46, "DU/1966/147"⟩, ⟨54, "DU/1959/59"⟩, ⟨56, "DU/1960/72"⟩, ⟨57, "DU/1961/46"⟩, ⟨58, "DU/1961/43"⟩, ⟨59, "DU/1961/38"⟩, ⟨60, "DU/1962/153"⟩, ⟨61, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1971_115
