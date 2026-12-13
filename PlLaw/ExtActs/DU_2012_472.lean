import PlLaw.Ext

/-! DU/2012/472: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_472
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2007/115" => .uchylony
  | "DU/2007/136" => .obowiazujacy
  | "DU/2008/1194" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1391" => .obowiazujacy
  | "DU/2009/720" => .obowiazujacy
  | "DU/2010/1623" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨10, "DU/1994/414"⟩, ⟨14, "DU/1997/602"⟩, ⟨20, "DU/2008/1227"⟩, ⟨20, "DU/2009/620"⟩, ⟨20, "DU/2003/721"⟩, ⟨21, "DU/2007/136"⟩, ⟨21, "DU/2008/1391"⟩, ⟨21, "DU/2009/720"⟩, ⟨22, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/115"⟩, ⟨10, "DU/2010/1623"⟩, ⟨14, "DU/2005/908"⟩, ⟨20, "DU/2008/1194"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_472
