import PlLaw.Ext

/-! DU/2015/370: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_370
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2004/1809" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/262" => .uchylony
  | "DU/2009/975" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/361" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/352" => .uchylony
  | "DU/2015/55" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨85, "DU/2015/349"⟩, ⟨140, "DU/2004/1809"⟩, ⟨142, "DU/2013/361"⟩, ⟨166, "DU/2007/427"⟩, ⟨167, "DU/2015/349"⟩, ⟨169, "DU/1960/168"⟩, ⟨201, "DU/2012/1529"⟩, ⟨238, "DU/2012/1529"⟩, ⟨291, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨85, "DU/2009/975"⟩, ⟨85, "DU/2015/55"⟩, ⟨96, "DU/2009/975"⟩, ⟨122, "DU/2015/308"⟩, ⟨124, "DU/2015/308"⟩, ⟨141, "DU/2009/262"⟩, ⟨175, "DU/2015/308"⟩, ⟨189, "DU/2015/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_370
