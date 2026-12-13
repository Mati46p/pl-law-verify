import PlLaw.Ext

/-! DU/1991/496: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_496
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/84" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/165" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/108" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/33" => .uchylony
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/190" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/36" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/92" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1982/147"⟩, ⟨1, "DU/1991/92"⟩, ⟨7, "DU/1982/210"⟩, ⟨7, "DU/1987/181"⟩, ⟨7, "DU/1990/36"⟩, ⟨7, "DU/1990/87"⟩, ⟨7, "DU/1991/373"⟩, ⟨15, "DU/1964/296"⟩, ⟨18, "DU/1989/178"⟩, ⟨18, "DU/1989/192"⟩, ⟨18, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1983/176"⟩, ⟨7, "DU/1986/192"⟩, ⟨7, "DU/1988/324"⟩, ⟨7, "DU/1989/12"⟩, ⟨7, "DU/1989/33"⟩, ⟨7, "DU/1991/480"⟩, ⟨18, "DU/1987/165"⟩, ⟨18, "DU/1989/57"⟩, ⟨18, "DU/1989/108"⟩, ⟨18, "DU/1990/19"⟩, ⟨18, "DU/1990/190"⟩, ⟨18, "DU/1974/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_496
