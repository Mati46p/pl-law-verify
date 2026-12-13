import PlLaw.Ext

/-! DU/2016/1940: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1940
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2013/170" => .uchylony
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2014/598" => .obowiazujacy
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/645" => .uchylony
  | "DU/2016/691" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/691"⟩, ⟨0, "DU/2016/868"⟩, ⟨0, "DU/2016/1265"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/1860"⟩, ⟨1, "DU/2014/598"⟩, ⟨1, "DU/2014/1682"⟩, ⟨1, "DU/2004/1252"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/645"⟩, ⟨0, "DU/2004/1001"⟩, ⟨1, "DU/2013/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1940
