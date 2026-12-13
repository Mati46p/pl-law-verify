import PlLaw.Ext

/-! DU/1982/147: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_147
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/319" => .uchylony
  | "DU/1946/320" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1947/19" => .obowiazujacy
  | "DU/1950/312" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1953/113" => .uchylony
  | "DU/1954/184" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1961/159" => .uchylony
  | "DU/1962/166" => .uchylony
  | "DU/1964/278" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1982/81" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨155, "DU/1964/296"⟩, ⟨226, "DU/1964/93"⟩, ⟨226, "DU/1971/252"⟩, ⟨226, "DU/1982/81"⟩, ⟨238, "DU/1947/19"⟩, ⟨238, "DU/1964/93"⟩, ⟨239, "DU/1964/93"⟩, ⟨257, "DU/1964/94"⟩, ⟨257, "DU/1974/142"⟩, ⟨258, "DU/1964/94"⟩, ⟨258, "DU/1974/142"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨226, "DU/1976/122"⟩, ⟨256, "DU/1946/320"⟩, ⟨256, "DU/1950/349"⟩, ⟨257, "DU/1946/319"⟩, ⟨257, "DU/1950/312"⟩, ⟨257, "DU/1954/184"⟩, ⟨257, "DU/1961/159"⟩, ⟨257, "DU/1962/166"⟩, ⟨258, "DU/1946/321"⟩, ⟨258, "DU/1950/349"⟩, ⟨258, "DU/1953/113"⟩, ⟨258, "DU/1960/311"⟩, ⟨259, "DU/1964/278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_147
