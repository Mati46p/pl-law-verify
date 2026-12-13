import PlLaw.Ext

/-! DU/1997/518: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_518
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1988/84" => .uchylony
  | "DU/1991/17" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/335" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/661" => .obowiazujacy
  | "DU/1996/686" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/234"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1996/355"⟩, ⟨0, "DU/1996/723"⟩, ⟨11, "DU/1996/661"⟩, ⟨11, "DU/1991/17"⟩, ⟨12, "DU/1991/236"⟩, ⟨15, "DU/1996/561"⟩, ⟨15, "DU/1996/686"⟩, ⟨15, "DU/1994/163"⟩, ⟨39, "DU/1964/93"⟩, ⟨41, "DU/1992/85"⟩, ⟨42, "DU/1996/561"⟩, ⟨42, "DU/1996/775"⟩, ⟨42, "DU/1997/184"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/2"⟩, ⟨0, "DU/1996/283"⟩, ⟨15, "DU/1996/335"⟩, ⟨15, "DU/1996/647"⟩, ⟨41, "DU/1988/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_518
