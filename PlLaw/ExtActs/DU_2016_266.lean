import PlLaw.Ext

/-! DU/2016/266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2009/817" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/404" => .obowiazujacy
  | "DU/2011/1381" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1203" => .obowiazujacy
  | "DU/2013/1014" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2013/1166" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/934" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1501" => .uchylony
  | "DU/2014/1512" => .uchylony
  | "DU/2014/1695" => .uchylony
  | "DU/2014/1728" => .uchylony
  | "DU/2014/510" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1069" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1229" => .uchylony
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/1753" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1797" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/196" => .uchylony
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/2012" => .uchylony
  | "DU/2015/2167" => .uchylony
  | "DU/2015/2273" => .uchylony
  | "DU/2015/2278" => .obowiazujacy
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/2359" => .uchylony
  | "DU/2015/410" => .uchylony
  | "DU/2015/775" => .uchylony
  | "DU/2015/812" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨5, "DU/2013/1014"⟩, ⟨5, "DU/2015/1642"⟩, ⟨5, "DU/1991/131"⟩, ⟨8, "DU/1997/348"⟩, ⟨11, "DU/1997/602"⟩, ⟨12, "DU/2000/856"⟩, ⟨13, "DU/2015/1505"⟩, ⟨13, "DU/2015/1893"⟩, ⟨13, "DU/2001/18"⟩, ⟨17, "DU/2001/627"⟩, ⟨23, "DU/2003/449"⟩, ⟨26, "DU/2014/1146"⟩, ⟨26, "DU/2015/1513"⟩, ⟨26, "DU/2003/594"⟩, ⟨27, "DU/2015/1361"⟩, ⟨27, "DU/2006/1200"⟩, ⟨28, "DU/2006/1199"⟩, ⟨32, "DU/2007/343"⟩, ⟨33, "DU/2015/1485"⟩, ⟨33, "DU/2007/590"⟩, ⟨34, "DU/2007/905"⟩, ⟨34, "DU/2008/357"⟩, ⟨34, "DU/2009/817"⟩, ⟨34, "DU/2011/1381"⟩, ⟨35, "DU/2007/1031"⟩, ⟨36, "DU/2015/1960"⟩, ⟨36, "DU/2015/2300"⟩, ⟨36, "DU/2007/1379"⟩, ⟨37, "DU/2015/1045"⟩, ⟨37, "DU/2015/1777"⟩, ⟨37, "DU/2009/700"⟩, ⟨40, "DU/2015/2278"⟩, ⟨40, "DU/2009/1070"⟩, ⟨43, "DU/2010/404"⟩, ⟨44, "DU/2015/1926"⟩, ⟨51, "DU/2015/1272"⟩, ⟨51, "DU/2015/1505"⟩, ⟨51, "DU/2011/981"⟩, ⟨55, "DU/2011/789"⟩, ⟨56, "DU/2011/1386"⟩, ⟨59, "DU/2012/1203"⟩, ⟨59, "DU/2015/1069"⟩, ⟨60, "DU/2013/1160"⟩, ⟨63, "DU/2015/1223"⟩, ⟨68, "DU/2015/1265"⟩, ⟨68, "DU/2015/1753"⟩, ⟨69, "DU/2015/1272"⟩, ⟨69, "DU/2015/2281"⟩, ⟨69, "DU/2016/149"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/812"⟩, ⟨5, "DU/2013/934"⟩, ⟨8, "DU/2012/1059"⟩, ⟨11, "DU/2012/1137"⟩, ⟨13, "DU/2014/1512"⟩, ⟨17, "DU/2013/1232"⟩, ⟨26, "DU/2014/510"⟩, ⟨27, "DU/2014/1728"⟩, ⟨28, "DU/2015/775"⟩, ⟨32, "DU/2014/1695"⟩, ⟨33, "DU/2013/1166"⟩, ⟨34, "DU/2011/551"⟩, ⟨35, "DU/2015/1797"⟩, ⟨36, "DU/2015/410"⟩, ⟨37, "DU/2014/1501"⟩, ⟨40, "DU/2015/2273"⟩, ⟨44, "DU/2015/1229"⟩, ⟨44, "DU/2010/1496"⟩, ⟨48, "DU/2015/2167"⟩, ⟨48, "DU/2015/2359"⟩, ⟨48, "DU/2011/551"⟩, ⟨51, "DU/2015/196"⟩, ⟨56, "DU/2015/2012"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_266
