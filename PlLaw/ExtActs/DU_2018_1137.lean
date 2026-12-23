import PlLaw.Ext

/-! DU/2018/1137: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1137
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2001/1545"⟩, ⟨12, "DU/2015/222"⟩, ⟨23, "DU/1985/91"⟩, ⟨24, "DU/2015/222"⟩, ⟨28, "DU/1985/91"⟩, ⟨30, "DU/2010/857"⟩, ⟨31, "DU/2016/542"⟩, ⟨79, "DU/2015/222"⟩, ⟨110, "DU/2007/1170"⟩, ⟨116, "DU/2007/1170"⟩, ⟨133, "DU/2001/1545"⟩, ⟨134, "DU/1960/168"⟩, ⟨160, "DU/2024/1221"⟩, ⟨161, "DU/2002/1112"⟩, ⟨213, "DU/2009/1240"⟩, ⟨215, "DU/1966/151"⟩, ⟨225, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1137
