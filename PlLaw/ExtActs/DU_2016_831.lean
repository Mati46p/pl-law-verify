import PlLaw.Ext

/-! DU/2016/831: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_831
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/2359" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1997/348"⟩, ⟨12, "DU/2006/1199"⟩, ⟨13, "DU/1997/348"⟩, ⟨14, "DU/2019/2019"⟩, ⟨15, "DU/1997/348"⟩, ⟨17, "DU/1997/348"⟩, ⟨20, "DU/1994/414"⟩, ⟨26, "DU/2009/11"⟩, ⟨29, "DU/1964/296"⟩, ⟨37, "DU/2008/1459"⟩, ⟨38, "DU/2011/1060"⟩, ⟨39, "DU/2008/1459"⟩, ⟨49, "DU/2009/100"⟩, ⟨56, "DU/2009/1240"⟩, ⟨59, "DU/1994/414"⟩, ⟨60, "DU/2014/1200"⟩, ⟨63, "DU/2003/1568"⟩, ⟨65, "DU/1995/433"⟩, ⟨67, "DU/2019/2019"⟩, ⟨69, "DU/2012/1203"⟩, ⟨83, "DU/2012/1203"⟩, ⟨96, "DU/2000/1099"⟩, ⟨97, "DU/2000/1099"⟩, ⟨97, "DU/2005/1538"⟩, ⟨99, "DU/2000/1099"⟩, ⟨134, "DU/2005/1538"⟩, ⟨135, "DU/2000/1099"⟩, ⟨147, "DU/2006/1199"⟩, ⟨157, "DU/1997/553"⟩, ⟨157, "DU/2016/831"⟩, ⟨171, "DU/2012/1203"⟩, ⟨177, "DU/1994/414"⟩, ⟨177, "DU/2014/1200"⟩, ⟨189, "DU/1997/348"⟩, ⟨199, "DU/1997/553"⟩, ⟨199, "DU/2016/831"⟩, ⟨219, "DU/2014/1146"⟩, ⟨229, "DU/2008/1459"⟩, ⟨240, "DU/1997/348"⟩, ⟨241, "DU/2015/1223"⟩, ⟨247, "DU/2008/1459"⟩, ⟨252, "DU/2008/1459"⟩, ⟨268, "DU/2002/1204"⟩, ⟨277, "DU/1960/168"⟩, ⟨290, "DU/1997/553"⟩, ⟨322, "DU/2019/2019"⟩, ⟨340, "DU/2000/1099"⟩, ⟨343, "DU/2000/1099"⟩, ⟨344, "DU/2005/1538"⟩, ⟨381, "DU/2005/565"⟩, ⟨411, "DU/2005/565"⟩, ⟨416, "DU/2018/646"⟩, ⟨461, "DU/1997/926"⟩, ⟨478, "DU/2001/627"⟩, ⟨491, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨476, "DU/2015/2359"⟩, ⟨492, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_831
