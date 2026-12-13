import PlLaw.Ext

/-! DU/2016/766: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_766
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1786" => .uchylony
  | "DU/2013/1382" => .uchylony
  | "DU/2015/1260" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/866" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2015/978"⟩, ⟨21, "DU/2015/1260"⟩, ⟨21, "DU/2015/1844"⟩, ⟨21, "DU/2016/615"⟩, ⟨21, "DU/2005/1539"⟩, ⟨21, "DU/2000/1158"⟩, ⟨22, "DU/2000/1158"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2013/1382"⟩, ⟨55, "DU/2009/1786"⟩, ⟨55, "DU/2015/866"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_766
