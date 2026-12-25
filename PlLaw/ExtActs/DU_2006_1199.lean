import PlLaw.Ext

/-! DU/2006/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1934" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2021/255"⟩, ⟨20, "DU/2007/343"⟩, ⟨43, "DU/2015/478"⟩, ⟨58, "DU/2006/1200"⟩, ⟨59, "DU/2006/1200"⟩, ⟨60, "DU/1997/348"⟩, ⟨60, "DU/2013/21"⟩, ⟨61, "DU/2006/1200"⟩, ⟨61, "DU/2013/21"⟩, ⟨62, "DU/2015/478"⟩, ⟨80, "DU/2015/478"⟩, ⟨81, "DU/2015/478"⟩, ⟨88, "DU/2006/1200"⟩, ⟨89, "DU/2006/1200"⟩, ⟨90, "DU/2018/317"⟩, ⟨91, "DU/2018/317"⟩, ⟨92, "DU/2018/317"⟩, ⟨93, "DU/2003/789"⟩, ⟨95, "DU/2018/317"⟩, ⟨96, "DU/2003/789"⟩, ⟨97, "DU/1997/348"⟩, ⟨98, "DU/1984/268"⟩, ⟨98, "DU/1991/350"⟩, ⟨98, "DU/1992/86"⟩, ⟨100, "DU/2018/646"⟩, ⟨109, "DU/2009/11"⟩, ⟨110, "DU/2015/478"⟩, ⟨114, "DU/2009/11"⟩, ⟨120, "DU/2013/21"⟩, ⟨121, "DU/2013/21"⟩, ⟨134, "DU/2015/478"⟩, ⟨135, "DU/2015/478"⟩, ⟨137, "DU/2015/478"⟩, ⟨138, "DU/2015/478"⟩, ⟨146, "DU/2015/478"⟩, ⟨155, "DU/2015/478"⟩, ⟨156, "DU/2015/478"⟩, ⟨157, "DU/2015/478"⟩, ⟨159, "DU/2015/478"⟩, ⟨160, "DU/2015/478"⟩, ⟨169, "DU/1997/348"⟩, ⟨171, "DU/2002/1112"⟩, ⟨174, "DU/1984/268"⟩, ⟨175, "DU/2000/983"⟩, ⟨178, "DU/1960/168"⟩, ⟨181, "DU/2015/478"⟩, ⟨182, "DU/2018/646"⟩, ⟨184, "DU/2018/646"⟩, ⟨261, "DU/2018/646"⟩, ⟨262, "DU/2018/649"⟩, ⟨320, "DU/2009/11"⟩, ⟨370, "DU/2015/478"⟩, ⟨376, "DU/2015/478"⟩, ⟨390, "DU/2002/1204"⟩, ⟨445, "DU/1997/553"⟩, ⟨530, "DU/2001/25"⟩, ⟨531, "DU/1997/348"⟩, ⟨542, "DU/2015/478"⟩, ⟨555, "DU/2015/478"⟩, ⟨556, "DU/2015/478"⟩, ⟨557, "DU/2015/478"⟩, ⟨558, "DU/2015/478"⟩, ⟨559, "DU/2015/478"⟩, ⟨561, "DU/2015/478"⟩, ⟨573, "DU/2004/880"⟩, ⟨588, "DU/2015/478"⟩, ⟨588, "DU/2001/627"⟩, ⟨591, "DU/2015/478"⟩, ⟨592, "DU/2015/478"⟩, ⟨595, "DU/1991/444"⟩, ⟨597, "DU/2015/478"⟩, ⟨599, "DU/2015/478"⟩, ⟨608, "DU/2015/478"⟩, ⟨610, "DU/2015/478"⟩, ⟨611, "DU/2015/478"⟩, ⟨669, "DU/2018/646"⟩, ⟨670, "DU/2018/649"⟩, ⟨727, "DU/2018/646"⟩, ⟨728, "DU/2018/649"⟩, ⟨900, "DU/1997/553"⟩, ⟨950, "DU/1997/553"⟩, ⟨955, "DU/2018/317"⟩, ⟨976, "DU/1997/553"⟩, ⟨983, "DU/1997/553"⟩, ⟨985, "DU/2015/478"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1116, "DU/2003/1934"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1199
