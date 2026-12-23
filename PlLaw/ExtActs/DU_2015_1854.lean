import PlLaw.Ext

/-! DU/2015/1854: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1854
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2003/1325" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/594" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1450" => .uchylony
  | "DU/2013/763" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1052" => .uchylony
  | "DU/2015/128" => .uchylony
  | "DU/2015/1582" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/939"⟩, ⟨5, "DU/1964/296"⟩, ⟨6, "DU/2015/1582"⟩, ⟨6, "DU/2015/1830"⟩, ⟨6, "DU/1996/32"⟩, ⟨7, "DU/1997/484"⟩, ⟨10, "DU/2000/1310"⟩, ⟨10, "DU/2003/1325"⟩, ⟨10, "DU/2009/594"⟩, ⟨11, "DU/2005/684"⟩, ⟨12, "DU/2005/1398"⟩, ⟨13, "DU/2009/1240"⟩, ⟨14, "DU/2012/855"⟩, ⟨17, "DU/2014/827"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/128"⟩, ⟨5, "DU/2014/101"⟩, ⟨6, "DU/2013/763"⟩, ⟨7, "DU/2015/1052"⟩, ⟨12, "DU/2014/1025"⟩, ⟨13, "DU/2013/885"⟩, ⟨14, "DU/2013/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1854
