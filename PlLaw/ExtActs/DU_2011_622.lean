import PlLaw.Ext

/-! DU/2011/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/734" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/95" => .obowiazujacy
  | "DU/2004/962" => .uchylony
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1494" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2005/491" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/741" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1982/210"⟩, ⟨8, "DU/1982/124"⟩, ⟨16, "DU/1982/145"⟩, ⟨24, "DU/1982/230"⟩, ⟨31, "DU/1991/24"⟩, ⟨34, "DU/1991/91"⟩, ⟨46, "DU/1991/131"⟩, ⟨49, "DU/1991/350"⟩, ⟨65, "DU/1991/425"⟩, ⟨68, "DU/1991/444"⟩, ⟨72, "DU/1992/86"⟩, ⟨88, "DU/1995/713"⟩, ⟨97, "DU/1996/622"⟩, ⟨100, "DU/1997/152"⟩, ⟨105, "DU/1997/484"⟩, ⟨108, "DU/1997/602"⟩, ⟨113, "DU/1997/741"⟩, ⟨119, "DU/1997/740"⟩, ⟨122, "DU/1997/934"⟩, ⟨131, "DU/1997/926"⟩, ⟨150, "DU/1998/930"⟩, ⟨153, "DU/2000/1037"⟩, ⟨157, "DU/2000/1099"⟩, ⟨160, "DU/2001/25"⟩, ⟨161, "DU/2001/44"⟩, ⟨164, "DU/2001/43"⟩, ⟨167, "DU/2001/86"⟩, ⟨180, "DU/2001/639"⟩, ⟨183, "DU/2001/761"⟩, ⟨192, "DU/2001/734"⟩, ⟨208, "DU/2001/1371"⟩, ⟨224, "DU/2001/1381"⟩, ⟨237, "DU/2002/1007"⟩, ⟨248, "DU/2002/1112"⟩, ⟨255, "DU/2002/1661"⟩, ⟨268, "DU/2003/535"⟩, ⟨271, "DU/2003/507"⟩, ⟨274, "DU/2003/789"⟩, ⟨292, "DU/2003/1268"⟩, ⟨298, "DU/2003/2255"⟩, ⟨301, "DU/2004/95"⟩, ⟨305, "DU/2003/2221"⟩, ⟨311, "DU/2004/535"⟩, ⟨312, "DU/2004/386"⟩, ⟨316, "DU/2004/593"⟩, ⟨328, "DU/2004/622"⟩, ⟨347, "DU/2004/897"⟩, ⟨360, "DU/2004/1546"⟩, ⟨380, "DU/2004/2135"⟩, ⟨383, "DU/2004/2702"⟩, ⟨395, "DU/2005/1249"⟩, ⟨398, "DU/2005/1414"⟩, ⟨407, "DU/2005/1398"⟩, ⟨417, "DU/2005/1538"⟩, ⟨427, "DU/2006/127"⟩, ⟨434, "DU/2006/379"⟩, ⟨437, "DU/2006/1045"⟩, ⟨451, "DU/2006/1225"⟩, ⟨458, "DU/2006/1635"⟩, ⟨459, "DU/2007/849"⟩, ⟨462, "DU/2007/850"⟩, ⟨463, "DU/2007/859"⟩, ⟨479, "DU/2007/1033"⟩, ⟨483, "DU/2007/1378"⟩, ⟨486, "DU/2008/730"⟩, ⟨493, "DU/2008/1459"⟩, ⟨496, "DU/2009/157"⟩, ⟨501, "DU/2009/741"⟩, ⟨502, "DU/2009/1540"⟩, ⟨511, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/1994/96"⟩, ⟨94, "DU/1996/410"⟩, ⟨135, "DU/1997/882"⟩, ⟨179, "DU/2001/628"⟩, ⟨198, "DU/2001/679"⟩, ⟨234, "DU/2001/1450"⟩, ⟨263, "DU/2002/1671"⟩, ⟨280, "DU/2003/1151"⟩, ⟨288, "DU/2003/1188"⟩, ⟨291, "DU/2003/1299"⟩, ⟨295, "DU/2003/2217"⟩, ⟨302, "DU/2004/94"⟩, ⟨308, "DU/2004/574"⟩, ⟨332, "DU/2004/962"⟩, ⟨355, "DU/2004/1001"⟩, ⟨370, "DU/2004/1807"⟩, ⟨389, "DU/2005/289"⟩, ⟨392, "DU/2005/491"⟩, ⟨411, "DU/2005/1494"⟩, ⟨424, "DU/2005/1495"⟩, ⟨466, "DU/2007/921"⟩, ⟨540, "DU/2000/1191"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_622
