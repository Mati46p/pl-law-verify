import PlLaw.Ext

/-! DU/2015/1634: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1634
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2014/101" => .uchylony
  | "DU/2014/157" => .uchylony
  | "DU/2014/94" => .uchylony
  | "DU/2015/1094" => .uchylony
  | "DU/2015/128" => .uchylony
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1618" => .obowiazujacy
  | "DU/2015/184" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1618"⟩, ⟨0, "DU/2007/331"⟩, ⟨37, "DU/1964/296"⟩, ⟨40, "DU/2015/1485"⟩, ⟨40, "DU/1971/114"⟩, ⟨41, "DU/1997/939"⟩, ⟨42, "DU/2004/1546"⟩, ⟨43, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/184"⟩, ⟨37, "DU/2014/101"⟩, ⟨40, "DU/2015/1094"⟩, ⟨41, "DU/2015/128"⟩, ⟨42, "DU/2014/157"⟩, ⟨43, "DU/2014/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1634
