import PlLaw.Ext

/-! DU/2002/976: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_976
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/752" => .uchylony
  | "DU/2000/547" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/1790" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/320"⟩, ⟨0, "DU/2001/1438"⟩, ⟨3, "DU/1994/473"⟩, ⟨3, "DU/1997/255"⟩, ⟨3, "DU/1997/484"⟩, ⟨3, "DU/1997/943"⟩, ⟨3, "DU/1998/668"⟩, ⟨3, "DU/2000/983"⟩, ⟨3, "DU/2001/320"⟩, ⟨3, "DU/2001/1438"⟩, ⟨4, "DU/2001/1438"⟩, ⟨4, "DU/2001/1790"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/752"⟩, ⟨0, "DU/2001/1350"⟩, ⟨0, "DU/1997/369"⟩, ⟨3, "DU/1994/2"⟩, ⟨3, "DU/1994/369"⟩, ⟨3, "DU/2000/547"⟩, ⟨3, "DU/2001/19"⟩, ⟨3, "DU/2001/452"⟩, ⟨3, "DU/2001/1363"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_976
