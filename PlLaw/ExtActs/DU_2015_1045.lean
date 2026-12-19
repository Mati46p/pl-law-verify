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
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨5, "DU/2011/112"⟩, ⟨18, "DU/1998/578"⟩, ⟨19, "DU/1980/18"⟩, ⟨20, "DU/1982/230"⟩, ⟨31, "DU/1983/207"⟩, ⟨47, "DU/1984/268"⟩, ⟨68, "DU/1990/179"⟩, ⟨69, "DU/1990/462"⟩, ⟨70, "DU/1991/31"⟩, ⟨107, "DU/1991/400"⟩, ⟨108, "DU/1991/425"⟩, ⟨109, "DU/1992/428"⟩, ⟨110, "DU/1994/591"⟩, ⟨113, "DU/1996/622"⟩, ⟨122, "DU/1996/703"⟩, ⟨123, "DU/1997/43"⟩, ⟨124, "DU/1997/602"⟩, ⟨128, "DU/1997/753"⟩, ⟨130, "DU/1998/578"⟩, ⟨167, "DU/1990/95"⟩, ⟨169, "DU/1998/576"⟩, ⟨183, "DU/2000/718"⟩, ⟨184, "DU/2000/959"⟩, ⟨217, "DU/2000/985"⟩, ⟨220, "DU/2001/627"⟩, ⟨220, "DU/2004/880"⟩, ⟨221, "DU/2002/1682"⟩, ⟨230, "DU/2011/981"⟩, ⟨235, "DU/2004/593"⟩, ⟨239, "DU/2004/880"⟩, ⟨263, "DU/2005/1398"⟩, ⟨264, "DU/2005/1538"⟩, ⟨265, "DU/2008/1227"⟩, ⟨266, "DU/2008/1458"⟩, ⟨267, "DU/2009/700"⟩, ⟨267, "DU/2004/880"⟩, ⟨268, "DU/2009/1240"⟩, ⟨276, "DU/2010/675"⟩, ⟨277, "DU/2011/13"⟩, ⟨295, "DU/2011/112"⟩, ⟨298, "DU/2011/151"⟩, ⟨299, "DU/2011/235"⟩, ⟨300, "DU/2011/814"⟩, ⟨301, "DU/1990/95"⟩, ⟨301, "DU/1998/578"⟩, ⟨301, "DU/1998/576"⟩, ⟨302, "DU/1991/425"⟩, ⟨310, "DU/2011/887"⟩, ⟨316, "DU/2004/593"⟩, ⟨327, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨67, "DU/1985/138"⟩, ⟨129, "DU/1997/882"⟩, ⟨229, "DU/2003/1966"⟩, ⟨275, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1045
