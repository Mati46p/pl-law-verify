import PlLaw.Ext

/-! DU/2014/1491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/271" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/217" => .uchylony
  | "DU/2014/1004" => .obowiazujacy
  | "DU/2014/1138" => .obowiazujacy
  | "DU/2014/1384" => .uchylony
  | "DU/2014/1429" => .uchylony
  | "DU/2014/1435" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨17, "DU/1991/179"⟩, ⟨19, "DU/2001/1381"⟩, ⟨20, "DU/2009/1708"⟩, ⟨21, "DU/2011/654"⟩, ⟨25, "DU/2011/1039"⟩, ⟨26, "DU/2014/1138"⟩, ⟨95, "DU/2014/1004"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1027"⟩, ⟨17, "DU/2014/1429"⟩, ⟨18, "DU/2014/1384"⟩, ⟨18, "DU/2001/1083"⟩, ⟨19, "DU/2008/271"⟩, ⟨21, "DU/2013/217"⟩, ⟨25, "DU/2014/1435"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1491
