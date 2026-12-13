import PlLaw.Ext

/-! DU/2015/2009: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2009
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1314" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2015/1142" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1923" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2015/1893"⟩, ⟨3, "DU/2015/1923"⟩, ⟨3, "DU/1995/439"⟩, ⟨3, "DU/1997/769"⟩, ⟨4, "DU/1991/425"⟩, ⟨17, "DU/1995/702"⟩, ⟨49, "DU/1964/93"⟩, ⟨50, "DU/2000/1037"⟩, ⟨50, "DU/1964/93"⟩, ⟨141, "DU/2009/1240"⟩, ⟨160, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2015/1142"⟩, ⟨4, "DU/2004/2572"⟩, ⟨17, "DU/2012/1314"⟩, ⟨49, "DU/2014/121"⟩, ⟨50, "DU/2013/1030"⟩, ⟨141, "DU/2013/885"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2009
