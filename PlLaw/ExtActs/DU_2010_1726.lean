import PlLaw.Ext

/-! DU/2010/1726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2005/908" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1437" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/275" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/634" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1407" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1475" => .obowiazujacy
  | "DU/2010/1478" => .obowiazujacy
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/490" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨25, "DU/1991/464"⟩, ⟨26, "DU/1996/561"⟩, ⟨27, "DU/1997/602"⟩, ⟨30, "DU/2010/1427"⟩, ⟨30, "DU/2010/1475"⟩, ⟨30, "DU/2010/1578"⟩, ⟨30, "DU/1997/776"⟩, ⟨33, "DU/1998/1118"⟩, ⟨36, "DU/2000/1158"⟩, ⟨37, "DU/2004/386"⟩, ⟨38, "DU/2004/535"⟩, ⟨44, "DU/2004/2507"⟩, ⟨45, "DU/2005/1418"⟩, ⟨45, "DU/2006/1437"⟩, ⟨45, "DU/2008/1223"⟩, ⟨51, "DU/2006/1121"⟩, ⟨56, "DU/2006/1829"⟩, ⟨56, "DU/2009/100"⟩, ⟨57, "DU/2008/634"⟩, ⟨57, "DU/2008/1505"⟩, ⟨57, "DU/2009/961"⟩, ⟨57, "DU/2010/490"⟩, ⟨58, "DU/2008/730"⟩, ⟨58, "DU/2010/473"⟩, ⟨58, "DU/2010/620"⟩, ⟨63, "DU/2008/1507"⟩, ⟨64, "DU/2010/616"⟩, ⟨65, "DU/2010/617"⟩, ⟨66, "DU/2010/1478"⟩, ⟨67, "DU/2010/1578"⟩, ⟨85, "DU/2005/2251"⟩, ⟨85, "DU/2007/136"⟩, ⟨85, "DU/2009/100"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2007/1700"⟩, ⟨26, "DU/2002/1397"⟩, ⟨27, "DU/2005/908"⟩, ⟨30, "DU/2010/1407"⟩, ⟨33, "DU/2009/1227"⟩, ⟨36, "DU/2007/275"⟩, ⟨37, "DU/2007/1702"⟩, ⟨41, "DU/2008/415"⟩, ⟨41, "DU/2004/1001"⟩, ⟨48, "DU/2005/1468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1726
