import PlLaw.Ext

/-! DU/2007/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2007/556" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2016/542"⟩, ⟨4, "DU/2001/636"⟩, ⟨11, "DU/2024/1221"⟩, ⟨21, "DU/1997/602"⟩, ⟨21, "DU/2002/1112"⟩, ⟨24, "DU/2006/1700"⟩, ⟨39, "DU/2016/542"⟩, ⟨54, "DU/2016/542"⟩, ⟨127, "DU/2016/542"⟩, ⟨133, "DU/2016/542"⟩, ⟨134, "DU/2016/542"⟩, ⟨136, "DU/2024/1221"⟩, ⟨143, "DU/2016/542"⟩, ⟨150, "DU/2007/556"⟩, ⟨160, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_556
