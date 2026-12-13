import PlLaw.Ext

/-! DU/2015/1843: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1843
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2010/311" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/707" => .uchylony
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2000/1037"⟩, ⟨92, "DU/2015/349"⟩, ⟨95, "DU/2012/1529"⟩, ⟨95, "DU/2015/1830"⟩, ⟨97, "DU/2012/1529"⟩, ⟨109, "DU/2000/1037"⟩, ⟨129, "DU/2010/311"⟩, ⟨129, "DU/2013/276"⟩, ⟨129, "DU/2014/1543"⟩, ⟨135, "DU/1982/147"⟩, ⟨255, "DU/2012/1529"⟩, ⟨278, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2013/1030"⟩, ⟨135, "DU/2013/707"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1843
