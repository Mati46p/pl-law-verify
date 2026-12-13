import PlLaw.Ext

/-! DU/2012/181: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_181
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/351" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/1380" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/586" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2012/159" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2006/1410"⟩, ⟨7, "DU/2006/1410"⟩, ⟨8, "DU/2006/1410"⟩, ⟨9, "DU/2006/1410"⟩, ⟨10, "DU/2011/586"⟩, ⟨10, "DU/2011/657"⟩, ⟨10, "DU/2001/1381"⟩, ⟨13, "DU/2006/1410"⟩, ⟨93, "DU/2001/1381"⟩, ⟨97, "DU/2009/417"⟩, ⟨100, "DU/2010/353"⟩, ⟨100, "DU/2006/1410"⟩, ⟨100, "DU/1991/351"⟩, ⟨106, "DU/2006/1410"⟩, ⟨107, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2008/271"⟩, ⟨10, "DU/2010/679"⟩, ⟨92, "DU/2010/679"⟩, ⟨97, "DU/2012/159"⟩, ⟨100, "DU/2009/1380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_181
