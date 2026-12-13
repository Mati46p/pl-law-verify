import PlLaw.Ext

/-! DU/2015/357: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_357
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/1206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2012/941" => .obowiazujacy
  | "DU/2012/979" => .obowiazujacy
  | "DU/2013/827" => .obowiazujacy
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/191" => .uchylony
  | "DU/2014/7" => .obowiazujacy
  | "DU/2014/811" => .obowiazujacy
  | "DU/2015/149" => .uchylony
  | "DU/2015/45" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨162, "DU/2014/1198"⟩, ⟨162, "DU/1982/19"⟩, ⟨184, "DU/2009/458"⟩, ⟨185, "DU/2011/814"⟩, ⟨203, "DU/2013/827"⟩, ⟨203, "DU/2014/7"⟩, ⟨203, "DU/2014/811"⟩, ⟨211, "DU/2014/7"⟩, ⟨211, "DU/2014/811"⟩, ⟨221, "DU/2014/811"⟩, ⟨224, "DU/2014/1198"⟩, ⟨293, "DU/2011/1206"⟩, ⟨293, "DU/2012/941"⟩, ⟨293, "DU/2012/979"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2572"⟩, ⟨162, "DU/2014/191"⟩, ⟨179, "DU/2015/149"⟩, ⟨179, "DU/2004/1001"⟩, ⟨180, "DU/2012/572"⟩, ⟨180, "DU/2005/1365"⟩, ⟨185, "DU/2015/45"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_357
