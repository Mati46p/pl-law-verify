import PlLaw.Ext

/-! DU/2016/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1679"⟩, ⟨17, "DU/1999/636"⟩, ⟨18, "DU/2001/1148"⟩, ⟨20, "DU/2002/1679"⟩, ⟨21, "DU/2002/1679"⟩, ⟨23, "DU/1998/887"⟩, ⟨25, "DU/2007/589"⟩, ⟨26, "DU/2002/1679"⟩, ⟨28, "DU/2002/1679"⟩, ⟨44, "DU/2009/1240"⟩, ⟨49, "DU/2009/1240"⟩, ⟨61, "DU/1999/636"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2004/177"⟩, ⟨22, "DU/2004/1001"⟩, ⟨61, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1265
