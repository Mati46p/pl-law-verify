import PlLaw.Ext

/-! DU/2001/1791: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1791
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/157" => .uchylony
  | "DU/1991/200" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1000" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1349" => .obowiazujacy
  | "DU/2001/1405" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/668"⟩, ⟨7, "DU/1998/668"⟩, ⟨7, "DU/1998/1118"⟩, ⟨7, "DU/1999/636"⟩, ⟨7, "DU/1999/1256"⟩, ⟨7, "DU/2000/1104"⟩, ⟨7, "DU/2001/1349"⟩, ⟨7, "DU/2001/1405"⟩, ⟨28, "DU/1999/636"⟩, ⟨28, "DU/1999/1256"⟩, ⟨28, "DU/2000/633"⟩, ⟨28, "DU/2001/1075"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/200"⟩, ⟨0, "DU/1999/1000"⟩, ⟨0, "DU/1974/157"⟩, ⟨7, "DU/1998/651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1791
