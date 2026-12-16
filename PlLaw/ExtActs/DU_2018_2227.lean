import PlLaw.Ext

/-! DU/2018/2227: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2227
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2001/1198"⟩, ⟨95, "DU/2018/1668"⟩, ⟨116, "DU/2018/1668"⟩, ⟨166, "DU/1985/49"⟩, ⟨170, "DU/2018/2227"⟩, ⟨172, "DU/2011/322"⟩, ⟨172, "DU/1966/151"⟩, ⟨174, "DU/1996/55"⟩, ⟨175, "DU/1997/943"⟩, ⟨176, "DU/1999/930"⟩, ⟨177, "DU/2001/18"⟩, ⟨178, "DU/2001/25"⟩, ⟨179, "DU/2001/811"⟩, ⟨180, "DU/2001/1381"⟩, ⟨184, "DU/2004/622"⟩, ⟨185, "DU/2006/1225"⟩, ⟨186, "DU/2009/11"⟩, ⟨187, "DU/2011/322"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨197, "DU/2001/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2227
