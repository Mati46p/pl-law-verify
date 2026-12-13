import PlLaw.Ext

/-! DU/2015/1991: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1991
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2012/1133" => .uchylony
  | "DU/2012/159" => .uchylony
  | "DU/2013/1245" => .obowiazujacy
  | "DU/2013/262" => .uchylony
  | "DU/2013/267" => .uchylony
  | "DU/2013/757" => .uchylony
  | "DU/2013/947" => .uchylony
  | "DU/2014/1114" => .uchylony
  | "DU/2014/1384" => .uchylony
  | "DU/2014/1429" => .uchylony
  | "DU/2014/1435" => .uchylony
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1446" => .uchylony
  | "DU/2015/1633" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/345" => .uchylony
  | "DU/2015/464" => .uchylony
  | "DU/2015/581" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2015/636" => .uchylony
  | "DU/2015/651" => .uchylony
  | "DU/2015/793" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/657"⟩, ⟨100, "DU/2013/1245"⟩, ⟨100, "DU/1950/336"⟩, ⟨101, "DU/2014/1491"⟩, ⟨101, "DU/1991/179"⟩, ⟨106, "DU/2015/1633"⟩, ⟨106, "DU/2015/1893"⟩, ⟨106, "DU/1997/152"⟩, ⟨218, "DU/2001/1381"⟩, ⟨255, "DU/2004/2135"⟩, ⟨306, "DU/2015/1893"⟩, ⟨306, "DU/2005/1411"⟩, ⟨309, "DU/2006/1410"⟩, ⟨329, "DU/2009/417"⟩, ⟨340, "DU/2008/1570"⟩, ⟨350, "DU/2015/1066"⟩, ⟨350, "DU/2009/1708"⟩, ⟨353, "DU/2015/1830"⟩, ⟨353, "DU/2011/696"⟩, ⟨409, "DU/2011/654"⟩, ⟨422, "DU/2011/1039"⟩, ⟨527, "DU/1983/173"⟩, ⟨539, "DU/1960/168"⟩, ⟨540, "DU/1960/168"⟩, ⟨543, "DU/2011/657"⟩, ⟨546, "DU/2014/1662"⟩, ⟨546, "DU/2015/1893"⟩, ⟨546, "DU/2005/565"⟩, ⟨585, "DU/1983/173"⟩, ⟨596, "DU/2011/657"⟩, ⟨616, "DU/2001/1381"⟩, ⟨639, "DU/1983/173"⟩, ⟨650, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/636"⟩, ⟨100, "DU/2012/1133"⟩, ⟨101, "DU/2014/1429"⟩, ⟨106, "DU/2015/464"⟩, ⟨213, "DU/2014/1384"⟩, ⟨213, "DU/2001/1083"⟩, ⟨218, "DU/2008/271"⟩, ⟨255, "DU/2015/581"⟩, ⟨306, "DU/2015/793"⟩, ⟨309, "DU/2013/757"⟩, ⟨329, "DU/2012/159"⟩, ⟨340, "DU/2013/947"⟩, ⟨350, "DU/2015/651"⟩, ⟨353, "DU/2015/345"⟩, ⟨409, "DU/2015/618"⟩, ⟨422, "DU/2014/1435"⟩, ⟨527, "DU/2015/1446"⟩, ⟨539, "DU/2013/267"⟩, ⟨543, "DU/2015/636"⟩, ⟨546, "DU/2013/262"⟩, ⟨546, "DU/2014/1114"⟩, ⟨546, "DU/2001/1450"⟩, ⟨599, "DU/2001/1450"⟩, ⟨616, "DU/2008/271"⟩, ⟨653, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1991
