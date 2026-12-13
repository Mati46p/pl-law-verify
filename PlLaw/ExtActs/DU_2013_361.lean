import PlLaw.Ext

/-! DU/2013/361: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_361
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2004/1809" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2007/217" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/1220" => .uchylony
  | "DU/2009/262" => .uchylony
  | "DU/2009/326" => .uchylony
  | "DU/2010/1397" => .uchylony
  | "DU/2012/1164" => .uchylony
  | "DU/2012/145" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/86" => .uchylony
  | "DU/2013/124" => .uchylony
  | "DU/2013/311" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2007/427"⟩, ⟨156, "DU/2004/1809"⟩, ⟨168, "DU/1960/168"⟩, ⟨170, "DU/2004/76"⟩, ⟨177, "DU/2012/1529"⟩, ⟨202, "DU/2004/880"⟩, ⟨207, "DU/2004/880"⟩, ⟨234, "DU/2012/1529"⟩, ⟨283, "DU/2012/1529"⟩, ⟨349, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨117, "DU/2009/326"⟩, ⟨136, "DU/2012/145"⟩, ⟨136, "DU/2001/1229"⟩, ⟨170, "DU/2012/86"⟩, ⟨172, "DU/2010/1397"⟩, ⟨177, "DU/2012/1164"⟩, ⟨177, "DU/2013/311"⟩, ⟨177, "DU/2007/217"⟩, ⟨202, "DU/2009/1220"⟩, ⟨452, "DU/2013/124"⟩, ⟨453, "DU/2009/262"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_361
