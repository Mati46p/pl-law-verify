import PlLaw.Ext

/-! DU/1991/237: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_237
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1987/124" => .uchylony
  | "DU/1988/134" => .uchylony
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/319" => .uchylony
  | "DU/1991/236" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1985/85"⟩, ⟨0, "DU/1986/201"⟩, ⟨0, "DU/1989/107"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/251"⟩, ⟨0, "DU/1991/226"⟩, ⟨0, "DU/1991/236"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1975/91"⟩, ⟨0, "DU/1981/23"⟩, ⟨0, "DU/1985/162"⟩, ⟨0, "DU/1987/124"⟩, ⟨0, "DU/1988/134"⟩, ⟨0, "DU/1990/19"⟩, ⟨0, "DU/1990/319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_237
