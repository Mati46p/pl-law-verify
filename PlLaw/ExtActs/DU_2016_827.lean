import PlLaw.Ext

/-! DU/2016/827: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_827
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2014/272" => .uchylony
  | "DU/2014/598" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/385" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1240"⟩, ⟨0, "DU/2013/1291"⟩, ⟨5, "DU/2014/598"⟩, ⟨5, "DU/2014/923"⟩, ⟨5, "DU/2015/978"⟩, ⟨5, "DU/2015/1268"⟩, ⟨5, "DU/2015/1830"⟩, ⟨5, "DU/2006/1121"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/385"⟩, ⟨5, "DU/2014/272"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_827
