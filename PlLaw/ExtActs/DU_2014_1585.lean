import PlLaw.Ext

/-! DU/2014/1585: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1585
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/939"⟩, ⟨6, "DU/1997/939"⟩, ⟨13, "DU/1997/939"⟩, ⟨20, "DU/1997/741"⟩, ⟨25, "DU/1964/93"⟩, ⟨42, "DU/1964/93"⟩, ⟨67, "DU/2020/2320"⟩, ⟨69, "DU/1982/147"⟩, ⟨71, "DU/2012/1529"⟩, ⟨71, "DU/2020/2320"⟩, ⟨106, "DU/2015/1844"⟩, ⟨134, "DU/1983/207"⟩, ⟨142, "DU/1997/741"⟩, ⟨150, "DU/2025/146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1585
