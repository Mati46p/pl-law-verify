import PlLaw.Ext

/-! DU/1966/151: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1966_151
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/342" => .uchylony
  | "DU/1947/84" => .uchylony
  | "DU/1950/452" => .uchylony
  | "DU/1956/92" => .uchylony
  | "DU/1958/156" => .uchylony
  | "DU/1958/356" => .uchylony
  | "DU/1958/398" => .uchylony
  | "DU/1959/59" => .uchylony
  | "DU/1960/121" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/159" => .uchylony
  | "DU/1962/166" => .uchylony
  | "DU/1962/227" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/50" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/1964/296"⟩, ⟨58, "DU/1960/168"⟩, ⟨59, "DU/1960/168"⟩, ⟨128, "DU/1964/296"⟩, ⟨175, "DU/1964/93"⟩, ⟨217, "DU/1964/296"⟩, ⟨242, "DU/1964/296"⟩, ⟨245, "DU/1964/296"⟩, ⟨545, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨570, "DU/1958/156"⟩, ⟨570, "DU/1961/159"⟩, ⟨571, "DU/1958/398"⟩, ⟨571, "DU/1962/166"⟩, ⟨572, "DU/1962/166"⟩, ⟨579, "DU/1958/356"⟩, ⟨580, "DU/1960/121"⟩, ⟨580, "DU/1964/50"⟩, ⟨581, "DU/1958/356"⟩, ⟨582, "DU/1960/121"⟩, ⟨583, "DU/1962/227"⟩, ⟨583, "DU/1959/59"⟩, ⟨588, "DU/1956/92"⟩, ⟨593, "DU/1928/342"⟩, ⟨594, "DU/1947/84"⟩, ⟨595, "DU/1950/452"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1966_151
