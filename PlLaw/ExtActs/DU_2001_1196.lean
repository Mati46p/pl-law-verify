import PlLaw.Ext

/-! DU/2001/1196: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1196
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/170" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/664" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1325" => .obowiazujacy
  | "DU/2003/1591" => .uchylony
  | "DU/2003/16" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/993" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2014/730" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/122" => .uchylony
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/266" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2001/1196"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2003/495"⟩, ⟨2, "DU/2003/1325"⟩, ⟨3, "DU/2004/102"⟩, ⟨4, "DU/2005/1398"⟩, ⟨5, "DU/2005/1539"⟩, ⟨6, "DU/2007/331"⟩, ⟨7, "DU/2020/284"⟩, ⟨9, "DU/2003/495"⟩, ⟨10, "DU/2003/1325"⟩, ⟨11, "DU/2004/102"⟩, ⟨12, "DU/2005/1398"⟩, ⟨13, "DU/2005/1539"⟩, ⟨14, "DU/2007/331"⟩, ⟨15, "DU/2020/284"⟩, ⟨58, "DU/2020/1492"⟩, ⟨58, "DU/2020/1565"⟩, ⟨58, "DU/2020/2122"⟩, ⟨58, "DU/2020/2123"⟩, ⟨58, "DU/1992/86"⟩, ⟨60, "DU/2000/1037"⟩, ⟨62, "DU/1996/561"⟩, ⟨64, "DU/2020/1423"⟩, ⟨64, "DU/2020/2122"⟩, ⟨64, "DU/2020/2123"⟩, ⟨64, "DU/1997/926"⟩, ⟨95, "DU/2020/321"⟩, ⟨95, "DU/2020/568"⟩, ⟨95, "DU/2020/695"⟩, ⟨95, "DU/2020/875"⟩, ⟨95, "DU/2020/1291"⟩, ⟨95, "DU/1998/887"⟩, ⟨114, "DU/2014/913"⟩, ⟨125, "DU/2020/568"⟩, ⟨125, "DU/2020/1086"⟩, ⟨125, "DU/2020/1747"⟩, ⟨125, "DU/2020/2127"⟩, ⟨125, "DU/1997/484"⟩, ⟨144, "DU/2002/1661"⟩, ⟨151, "DU/2000/1037"⟩, ⟨166, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/2020/1406"⟩, ⟨60, "DU/2020/1526"⟩, ⟨64, "DU/2020/1325"⟩, ⟨95, "DU/2020/266"⟩, ⟨114, "DU/2014/730"⟩, ⟨114, "DU/1995/420"⟩, ⟨125, "DU/2020/122"⟩, ⟨144, "DU/2002/664"⟩, ⟨144, "DU/2002/984"⟩, ⟨144, "DU/2003/16"⟩, ⟨144, "DU/2003/1188"⟩, ⟨144, "DU/2003/1591"⟩, ⟨144, "DU/1994/344"⟩, ⟨149, "DU/2008/993"⟩, ⟨149, "DU/2009/1323"⟩, ⟨149, "DU/1985/170"⟩, ⟨166, "DU/2020/1990"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1196
