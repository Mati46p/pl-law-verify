import PlLaw.Ext

/-! DU/2017/88: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_88
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/930" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2024" => .obowiazujacy
  | "DU/2016/2137" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/471" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2260"⟩, ⟨0, "DU/2009/1540"⟩, ⟨136, "DU/2016/2024"⟩, ⟨136, "DU/2016/2138"⟩, ⟨136, "DU/1999/930"⟩, ⟨142, "DU/2016/1947"⟩, ⟨142, "DU/2016/2255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/471"⟩, ⟨136, "DU/2016/2137"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_88
