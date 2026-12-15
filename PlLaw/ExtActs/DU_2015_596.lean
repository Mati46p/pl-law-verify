import PlLaw.Ext

/-! DU/2015/596: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_596
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/1409" => .uchylony
  | "DU/2013/217" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/243" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/1994/414"⟩, ⟨43, "DU/2011/654"⟩, ⟨61, "DU/2014/827"⟩, ⟨61, "DU/2014/1198"⟩, ⟨112, "DU/1994/414"⟩, ⟨120, "DU/2011/654"⟩, ⟨155, "DU/2014/1822"⟩, ⟨155, "DU/2015/529"⟩, ⟨155, "DU/1990/462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨37, "DU/2013/1409"⟩, ⟨43, "DU/2013/217"⟩, ⟨61, "DU/2014/243"⟩, ⟨61, "DU/2004/1800"⟩, ⟨131, "DU/2004/1800"⟩, ⟨155, "DU/2014/1402"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_596
