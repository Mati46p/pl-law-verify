import PlLaw.Ext

/-! DU/2015/1045: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1045
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨19, "DU/1980/18"⟩, ⟨20, "DU/1982/230"⟩, ⟨31, "DU/1983/207"⟩, ⟨46, "DU/1984/268"⟩, ⟨67, "DU/1990/179"⟩, ⟨68, "DU/1990/462"⟩, ⟨69, "DU/1991/31"⟩, ⟨104, "DU/1991/400"⟩, ⟨105, "DU/1991/425"⟩, ⟨106, "DU/1992/428"⟩, ⟨107, "DU/1994/591"⟩, ⟨110, "DU/1996/622"⟩, ⟨119, "DU/1996/703"⟩, ⟨120, "DU/1997/43"⟩, ⟨121, "DU/1997/602"⟩, ⟨125, "DU/1997/753"⟩, ⟨127, "DU/1998/578"⟩, ⟨165, "DU/1998/576"⟩, ⟨179, "DU/2000/718"⟩, ⟨180, "DU/2000/959"⟩, ⟨208, "DU/2000/985"⟩, ⟨211, "DU/2001/627"⟩, ⟨212, "DU/2002/1682"⟩, ⟨226, "DU/2004/593"⟩, ⟨230, "DU/2004/880"⟩, ⟨254, "DU/2005/1398"⟩, ⟨255, "DU/2005/1538"⟩, ⟨256, "DU/2008/1227"⟩, ⟨257, "DU/2008/1458"⟩, ⟨258, "DU/2009/700"⟩, ⟨259, "DU/2009/1240"⟩, ⟨267, "DU/2010/675"⟩, ⟨268, "DU/2011/13"⟩, ⟨282, "DU/2011/112"⟩, ⟨285, "DU/2011/151"⟩, ⟨286, "DU/2011/235"⟩, ⟨287, "DU/2011/814"⟩, ⟨297, "DU/2011/887"⟩, ⟨313, "DU/2011/789"⟩, ⟨314, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨66, "DU/1985/138"⟩, ⟨126, "DU/1997/882"⟩, ⟨220, "DU/2003/1966"⟩, ⟨266, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1045
