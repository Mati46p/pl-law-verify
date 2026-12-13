import PlLaw.Ext

/-! DU/1991/75: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_75
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/122" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/84" => .uchylony
  | "DU/1989/143" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/540" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨154, "DU/1990/206"⟩, ⟨154, "DU/1990/390"⟩, ⟨154, "DU/1990/540"⟩, ⟨165, "DU/1982/269"⟩, ⟨165, "DU/1987/180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨151, "DU/1989/143"⟩, ⟨165, "DU/1982/122"⟩, ⟨165, "DU/1986/202"⟩, ⟨165, "DU/1987/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_75
