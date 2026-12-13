import PlLaw.Ext

/-! DU/2011/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/2" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/276" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1540"⟩, ⟨0, "DU/2010/857"⟩, ⟨0, "DU/2011/622"⟩, ⟨41, "DU/1997/939"⟩, ⟨42, "DU/2010/1228"⟩, ⟨45, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/1996/2"⟩, ⟨41, "DU/2002/665"⟩, ⟨42, "DU/2010/276"⟩, ⟨42, "DU/2000/1216"⟩, ⟨46, "DU/2004/1800"⟩, ⟨50, "DU/2009/1323"⟩, ⟨79, "DU/2004/27"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_779
