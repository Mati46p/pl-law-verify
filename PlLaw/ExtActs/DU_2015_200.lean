import PlLaw.Ext

/-! DU/2015/200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2013/1205" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/1409" => .uchylony
  | "DU/2013/1594" => .uchylony
  | "DU/2014/1101" => .obowiazujacy
  | "DU/2014/1160" => .uchylony
  | "DU/2014/1201" => .uchylony
  | "DU/2014/1559" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/789"⟩, ⟨48, "DU/1994/414"⟩, ⟨49, "DU/2014/40"⟩, ⟨49, "DU/2014/1101"⟩, ⟨49, "DU/1995/78"⟩, ⟨50, "DU/2000/948"⟩, ⟨51, "DU/2014/1559"⟩, ⟨51, "DU/2006/61"⟩, ⟨52, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1594"⟩, ⟨48, "DU/2013/1409"⟩, ⟨49, "DU/2013/1205"⟩, ⟨50, "DU/2014/1160"⟩, ⟨51, "DU/2014/1201"⟩, ⟨52, "DU/2013/1235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_200
