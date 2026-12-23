import PlLaw.Ext

/-! DU/2017/191: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_191
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1440" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1920"⟩, ⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2255"⟩, ⟨0, "DU/1985/60"⟩, ⟨3, "DU/2005/2251"⟩, ⟨3, "DU/2007/136"⟩, ⟨3, "DU/2009/100"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2016/1984"⟩, ⟨4, "DU/2016/2260"⟩, ⟨4, "DU/2017/60"⟩, ⟨4, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1440"⟩, ⟨4, "DU/2016/1870"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_191
