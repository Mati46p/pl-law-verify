import PlLaw.Ext

/-! DU/1992/85: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_85
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1984/103" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1986/192" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1988/84" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1989/440" => .obowiazujacy
  | "DU/1989/445" => .uchylony
  | "DU/1990/343" => .uchylony
  | "DU/1990/503" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/1" => .uchylony
  | "DU/1991/150" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/320" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/421" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/458" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/472" => .uchylony
  | "DU/1991/475" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/464"⟩, ⟨1, "DU/1991/475"⟩, ⟨15, "DU/1982/210"⟩, ⟨15, "DU/1987/181"⟩, ⟨15, "DU/1990/37"⟩, ⟨15, "DU/1990/87"⟩, ⟨15, "DU/1991/373"⟩, ⟨15, "DU/1991/496"⟩, ⟨19, "DU/1991/350"⟩, ⟨21, "DU/1989/440"⟩, ⟨33, "DU/1991/24"⟩, ⟨33, "DU/1991/199"⟩, ⟨33, "DU/1991/448"⟩, ⟨33, "DU/1991/464"⟩, ⟨48, "DU/1991/75"⟩, ⟨49, "DU/1991/350"⟩, ⟨53, "DU/1985/100"⟩, ⟨55, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1991/18"⟩, ⟨1, "DU/1991/150"⟩, ⟨1, "DU/1991/421"⟩, ⟨15, "DU/1983/176"⟩, ⟨15, "DU/1986/192"⟩, ⟨15, "DU/1988/324"⟩, ⟨15, "DU/1989/12"⟩, ⟨15, "DU/1989/33"⟩, ⟨15, "DU/1991/480"⟩, ⟨19, "DU/1990/343"⟩, ⟨19, "DU/1986/192"⟩, ⟨20, "DU/1988/84"⟩, ⟨30, "DU/1989/445"⟩, ⟨30, "DU/1991/253"⟩, ⟨30, "DU/1991/320"⟩, ⟨30, "DU/1991/442"⟩, ⟨33, "DU/1991/450"⟩, ⟨40, "DU/1991/1"⟩, ⟨48, "DU/1991/450"⟩, ⟨49, "DU/1991/201"⟩, ⟨49, "DU/1991/472"⟩, ⟨53, "DU/1984/103"⟩, ⟨53, "DU/1990/84"⟩, ⟨53, "DU/1990/503"⟩, ⟨53, "DU/1991/442"⟩, ⟨53, "DU/1991/458"⟩, ⟨54, "DU/1991/442"⟩, ⟨60, "DU/1991/480"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_85
