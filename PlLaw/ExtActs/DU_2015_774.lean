import PlLaw.Ext

/-! DU/2015/774: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_774
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/1409" => .uchylony
  | "DU/2013/482" => .uchylony
  | "DU/2013/627" => .uchylony
  | "DU/2014/1446" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2014/849" => .uchylony
  | "DU/2015/199" => .uchylony
  | "DU/2015/397" => .obowiazujacy
  | "DU/2015/443" => .obowiazujacy
  | "DU/2015/460" => .uchylony
  | "DU/2015/528" => .obowiazujacy
  | "DU/2015/699" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨1, "DU/1971/114"⟩, ⟨6, "DU/1985/60"⟩, ⟨21, "DU/2015/528"⟩, ⟨21, "DU/2015/699"⟩, ⟨21, "DU/1991/31"⟩, ⟨28, "DU/1994/414"⟩, ⟨34, "DU/2001/627"⟩, ⟨35, "DU/2015/443"⟩, ⟨35, "DU/2003/717"⟩, ⟨51, "DU/2015/397"⟩, ⟨51, "DU/2003/1568"⟩, ⟨58, "DU/2004/880"⟩, ⟨105, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1619"⟩, ⟨1, "DU/2013/482"⟩, ⟨6, "DU/2015/460"⟩, ⟨21, "DU/2014/849"⟩, ⟨28, "DU/2013/1409"⟩, ⟨34, "DU/2013/1232"⟩, ⟨35, "DU/2015/199"⟩, ⟨51, "DU/2014/1446"⟩, ⟨58, "DU/2013/627"⟩, ⟨105, "DU/2013/1235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_774
