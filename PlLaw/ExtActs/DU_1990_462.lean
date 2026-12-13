import PlLaw.Ext

/-! DU/1990/462: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_462
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1953/94" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1983/210" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1988/207" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/319" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨509, "DU/1985/85"⟩, ⟨509, "DU/1989/190"⟩, ⟨509, "DU/1990/206"⟩, ⟨539, "DU/1971/114"⟩, ⟨585, "DU/1989/104"⟩, ⟨585, "DU/1989/154"⟩, ⟨585, "DU/1989/178"⟩, ⟨585, "DU/1990/179"⟩, ⟨585, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨509, "DU/1983/210"⟩, ⟨509, "DU/1985/181"⟩, ⟨509, "DU/1959/70"⟩, ⟨585, "DU/1988/207"⟩, ⟨585, "DU/1990/319"⟩, ⟨586, "DU/1953/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_462
