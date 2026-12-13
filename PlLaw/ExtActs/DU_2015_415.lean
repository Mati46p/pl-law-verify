import PlLaw.Ext

/-! DU/2015/415: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_415
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2012/145" => .uchylony
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/361" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/352" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨207, "DU/2012/1512"⟩, ⟨207, "DU/2013/865"⟩, ⟨212, "DU/1960/168"⟩, ⟨275, "DU/2012/1529"⟩, ⟨317, "DU/2015/349"⟩, ⟨326, "DU/2012/1529"⟩, ⟨383, "DU/2012/1529"⟩, ⟨462, "DU/2013/361"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨141, "DU/2015/308"⟩, ⟨146, "DU/2012/145"⟩, ⟨146, "DU/2001/1229"⟩, ⟨218, "DU/2015/308"⟩, ⟨262, "DU/2015/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_415
