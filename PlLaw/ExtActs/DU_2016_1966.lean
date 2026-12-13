import PlLaw.Ext

/-! DU/2016/1966: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1966
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2041" => .uchylony
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1782" => .uchylony
  | "DU/2015/1165" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1829" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2016/542"⟩, ⟨16, "DU/2016/1228"⟩, ⟨16, "DU/2016/1579"⟩, ⟨55, "DU/2004/881"⟩, ⟨58, "DU/2016/1948"⟩, ⟨92, "DU/2015/1165"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/2016/1829"⟩, ⟨58, "DU/2004/1807"⟩, ⟨90, "DU/2004/2041"⟩, ⟨90, "DU/2006/1782"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1966
