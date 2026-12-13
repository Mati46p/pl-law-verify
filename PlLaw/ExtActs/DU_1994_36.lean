import PlLaw.Ext

/-! DU/1994/36: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_36
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1970/134" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1976/121" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1984/270" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/540" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1992/19" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/31" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨40, "DU/1960/168"⟩, ⟨159, "DU/1964/296"⟩, ⟨235, "DU/1992/254"⟩, ⟨258, "DU/1990/540"⟩, ⟨262, "DU/1985/85"⟩, ⟨262, "DU/1989/190"⟩, ⟨262, "DU/1990/198"⟩, ⟨262, "DU/1990/206"⟩, ⟨262, "DU/1990/540"⟩, ⟨262, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨235, "DU/1992/31"⟩, ⟨235, "DU/1970/134"⟩, ⟨238, "DU/1992/19"⟩, ⟨238, "DU/1976/121"⟩, ⟨262, "DU/1983/139"⟩, ⟨262, "DU/1984/270"⟩, ⟨262, "DU/1991/422"⟩, ⟨262, "DU/1972/341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_36
