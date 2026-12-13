import PlLaw.Ext

/-! DU/1991/373: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_373
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1990/175" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/540" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1990/206"⟩, ⟨5, "DU/1990/390"⟩, ⟨5, "DU/1990/540"⟩, ⟨25, "DU/1982/210"⟩, ⟨25, "DU/1987/181"⟩, ⟨25, "DU/1990/37"⟩, ⟨25, "DU/1990/87"⟩, ⟨26, "DU/1990/36"⟩, ⟨26, "DU/1990/74"⟩, ⟨26, "DU/1990/175"⟩, ⟨26, "DU/1990/198"⟩, ⟨34, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/1983/176"⟩, ⟨25, "DU/1986/192"⟩, ⟨25, "DU/1988/324"⟩, ⟨25, "DU/1989/12"⟩, ⟨25, "DU/1989/33"⟩, ⟨33, "DU/1990/464"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_373
