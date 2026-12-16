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
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/2359" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1946" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1997/348"⟩, ⟨12, "DU/2006/1199"⟩, ⟨13, "DU/1997/348"⟩, ⟨14, "DU/2019/2019"⟩, ⟨15, "DU/1997/348"⟩, ⟨17, "DU/1997/348"⟩, ⟨20, "DU/1994/414"⟩, ⟨25, "DU/2009/11"⟩, ⟨28, "DU/1964/296"⟩, ⟨36, "DU/2008/1459"⟩, ⟨48, "DU/2009/100"⟩, ⟨55, "DU/2009/1240"⟩, ⟨58, "DU/1994/414"⟩, ⟨64, "DU/1995/433"⟩, ⟨66, "DU/2019/2019"⟩, ⟨68, "DU/2012/1203"⟩, ⟨83, "DU/2012/1203"⟩, ⟨97, "DU/2000/1099"⟩, ⟨98, "DU/2000/1099"⟩, ⟨98, "DU/2005/1538"⟩, ⟨100, "DU/2000/1099"⟩, ⟨135, "DU/2005/1538"⟩, ⟨136, "DU/2000/1099"⟩, ⟨148, "DU/2006/1199"⟩, ⟨158, "DU/1997/553"⟩, ⟨158, "DU/2016/831"⟩, ⟨172, "DU/2012/1203"⟩, ⟨179, "DU/1994/414"⟩, ⟨179, "DU/2014/1200"⟩, ⟨192, "DU/1997/348"⟩, ⟨199, "DU/1997/553"⟩, ⟨199, "DU/2016/831"⟩, ⟨200, "DU/1997/553"⟩, ⟨200, "DU/2016/831"⟩, ⟨202, "DU/1997/553"⟩, ⟨202, "DU/2016/831"⟩, ⟨223, "DU/2014/1146"⟩, ⟨234, "DU/2008/1459"⟩, ⟨245, "DU/1997/348"⟩, ⟨246, "DU/2015/1223"⟩, ⟨252, "DU/2008/1459"⟩, ⟨257, "DU/2008/1459"⟩, ⟨273, "DU/2002/1204"⟩, ⟨282, "DU/1960/168"⟩, ⟨295, "DU/1997/553"⟩, ⟨326, "DU/2019/2019"⟩, ⟨345, "DU/2000/1099"⟩, ⟨348, "DU/2000/1099"⟩, ⟨387, "DU/2005/565"⟩, ⟨417, "DU/2005/565"⟩, ⟨422, "DU/2018/646"⟩, ⟨481, "DU/2001/627"⟩, ⟨494, "DU/1997/348"⟩, ⟨498, "DU/2024/1946"⟩, ⟨499, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨479, "DU/2015/2359"⟩, ⟨495, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_831
