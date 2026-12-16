import PlLaw.Ext

/-! DU/1983/33: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1983_33
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1973/225" => .uchylony
  | "DU/1974/280" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/113" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨118, "DU/1982/19"⟩, ⟨134, "DU/1982/124"⟩, ⟨135, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1973/225"⟩, ⟨3, "DU/1975/105"⟩, ⟨4, "DU/1975/232"⟩, ⟨6, "DU/1976/235"⟩, ⟨6, "DU/1982/267"⟩, ⟨11, "DU/1974/280"⟩, ⟨28, "DU/1975/105"⟩, ⟨46, "DU/1973/225"⟩, ⟨57, "DU/1975/232"⟩, ⟨106, "DU/1976/235"⟩, ⟨127, "DU/1982/113"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1983_33
