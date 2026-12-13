import PlLaw.Ext

/-! DU/2014/1101: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1101
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1282" => .uchylony
  | "DU/2013/1107" => .uchylony
  | "DU/2013/1136" => .uchylony
  | "DU/2013/1205" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/627" => .uchylony
  | "DU/2013/686" => .uchylony
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/148" => .uchylony
  | "DU/2014/210" => .uchylony
  | "DU/2014/40" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨118, "DU/2013/888"⟩, ⟨118, "DU/1991/335"⟩, ⟨128, "DU/2014/40"⟩, ⟨128, "DU/1995/78"⟩, ⟨132, "DU/1997/348"⟩, ⟨133, "DU/2001/25"⟩, ⟨134, "DU/2001/1085"⟩, ⟨135, "DU/2004/880"⟩, ⟨140, "DU/2006/1635"⟩, ⟨141, "DU/2007/493"⟩, ⟨193, "DU/2008/865"⟩, ⟨194, "DU/2008/1227"⟩, ⟨205, "DU/2009/1070"⟩, ⟨206, "DU/2013/21"⟩, ⟨218, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1232"⟩, ⟨118, "DU/2013/686"⟩, ⟨128, "DU/2013/1205"⟩, ⟨132, "DU/2012/1059"⟩, ⟨133, "DU/2014/148"⟩, ⟨135, "DU/2013/627"⟩, ⟨140, "DU/2012/1282"⟩, ⟨141, "DU/2014/210"⟩, ⟨193, "DU/2013/1136"⟩, ⟨194, "DU/2013/1235"⟩, ⟨205, "DU/2013/1107"⟩, ⟨218, "DU/2009/712"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1101
