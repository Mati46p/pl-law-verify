import PlLaw.Ext

/-! DU/2015/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/154" => .uchylony
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2013/1144" => .uchylony
  | "DU/2013/1340" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | "DU/2014/1106" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1415" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/159" => .uchylony
  | "DU/2014/1620" => .uchylony
  | "DU/2014/170" => .uchylony
  | "DU/2014/191" => .uchylony
  | "DU/2014/272" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1082" => .uchylony
  | "DU/2015/114" => .uchylony
  | "DU/2015/121" => .uchylony
  | "DU/2015/1217" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/149" => .uchylony
  | "DU/2015/192" => .uchylony
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/355" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/584" => .uchylony
  | "DU/2015/704" => .uchylony
  | "DU/2015/839" => .uchylony
  | "DU/2015/900" => .uchylony
  | "DU/2015/990" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨34, "DU/2014/1198"⟩, ⟨34, "DU/2015/357"⟩, ⟨34, "DU/1982/19"⟩, ⟨35, "DU/1990/179"⟩, ⟨42, "DU/1990/462"⟩, ⟨48, "DU/2015/1066"⟩, ⟨48, "DU/2015/1217"⟩, ⟨48, "DU/1991/24"⟩, ⟨49, "DU/1991/400"⟩, ⟨58, "DU/1994/214"⟩, ⟨59, "DU/1997/1080"⟩, ⟨60, "DU/1998/887"⟩, ⟨63, "DU/1999/636"⟩, ⟨81, "DU/2002/676"⟩, ⟨86, "DU/2015/1220"⟩, ⟨86, "DU/2003/844"⟩, ⟨95, "DU/2003/2255"⟩, ⟨105, "DU/2006/710"⟩, ⟨110, "DU/2006/708"⟩, ⟨115, "DU/2006/1121"⟩, ⟨116, "DU/2015/1045"⟩, ⟨116, "DU/2015/1217"⟩, ⟨122, "DU/2010/523"⟩, ⟨131, "DU/2010/617"⟩, ⟨132, "DU/2010/619"⟩, ⟨133, "DU/2015/249"⟩, ⟨136, "DU/2010/1700"⟩, ⟨136, "DU/2013/675"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1502"⟩, ⟨34, "DU/2014/191"⟩, ⟨35, "DU/2015/355"⟩, ⟨42, "DU/2014/1402"⟩, ⟨48, "DU/2015/704"⟩, ⟨49, "DU/2013/1340"⟩, ⟨58, "DU/2015/900"⟩, ⟨59, "DU/2013/1144"⟩, ⟨60, "DU/2015/121"⟩, ⟨63, "DU/2014/159"⟩, ⟨74, "DU/2014/170"⟩, ⟨74, "DU/2001/298"⟩, ⟨81, "DU/2010/154"⟩, ⟨86, "DU/2015/192"⟩, ⟨89, "DU/2014/1414"⟩, ⟨89, "DU/2003/1750"⟩, ⟨95, "DU/2015/114"⟩, ⟨96, "DU/2015/149"⟩, ⟨96, "DU/2004/1001"⟩, ⟨99, "DU/2015/584"⟩, ⟨99, "DU/2004/1807"⟩, ⟨100, "DU/2012/572"⟩, ⟨100, "DU/2005/1365"⟩, ⟨105, "DU/2014/1106"⟩, ⟨110, "DU/2014/1411"⟩, ⟨115, "DU/2014/272"⟩, ⟨116, "DU/2015/990"⟩, ⟨116, "DU/2009/1323"⟩, ⟨122, "DU/2014/1415"⟩, ⟨131, "DU/2015/839"⟩, ⟨132, "DU/2015/1082"⟩, ⟨133, "DU/2014/1620"⟩, ⟨133, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1268
