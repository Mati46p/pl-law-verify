import PlLaw.Ext

/-! DU/2017/1530: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1530
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1668"⟩, ⟨12, "DU/2018/1668"⟩, ⟨15, "DU/1999/999"⟩, ⟨16, "DU/2018/1668"⟩, ⟨47, "DU/2006/1592"⟩, ⟨48, "DU/2006/1592"⟩, ⟨49, "DU/1974/141"⟩, ⟨58, "DU/2006/1592"⟩, ⟨99, "DU/1974/141"⟩, ⟨105, "DU/2005/565"⟩, ⟨129, "DU/2018/1668"⟩, ⟨132, "DU/2018/1668"⟩, ⟨165, "DU/2018/1668"⟩, ⟨169, "DU/2018/1668"⟩, ⟨170, "DU/2018/1668"⟩, ⟨172, "DU/2018/1668"⟩, ⟨193, "DU/2001/1198"⟩, ⟨207, "DU/2011/1092"⟩, ⟨215, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1530
