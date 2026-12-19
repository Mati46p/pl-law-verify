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
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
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
  | "DU/2010/278" => .uchylony
  | "DU/2011/151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1982/210"⟩, ⟨8, "DU/1982/124"⟩, ⟨17, "DU/1982/145"⟩, ⟨26, "DU/1982/230"⟩, ⟨33, "DU/1991/24"⟩, ⟨36, "DU/1991/91"⟩, ⟨50, "DU/1991/131"⟩, ⟨53, "DU/1991/350"⟩, ⟨69, "DU/1991/425"⟩, ⟨72, "DU/1991/444"⟩, ⟨76, "DU/1992/86"⟩, ⟨92, "DU/1995/713"⟩, ⟨101, "DU/1996/622"⟩, ⟨104, "DU/1997/152"⟩, ⟨109, "DU/1997/484"⟩, ⟨117, "DU/1997/741"⟩, ⟨123, "DU/1997/740"⟩, ⟨126, "DU/1997/934"⟩, ⟨135, "DU/1997/926"⟩, ⟨154, "DU/1998/930"⟩, ⟨157, "DU/2000/1037"⟩, ⟨164, "DU/2001/25"⟩, ⟨165, "DU/2001/44"⟩, ⟨168, "DU/2001/43"⟩, ⟨171, "DU/2001/86"⟩, ⟨184, "DU/1997/724"⟩, ⟨203, "DU/1997/724"⟩, ⟨220, "DU/1997/724"⟩, ⟨243, "DU/1997/724"⟩, ⟨256, "DU/2001/639"⟩, ⟨259, "DU/2001/761"⟩, ⟨268, "DU/2001/734"⟩, ⟨284, "DU/2001/1371"⟩, ⟨300, "DU/2001/1381"⟩, ⟨324, "DU/2002/1112"⟩, ⟨331, "DU/2002/1661"⟩, ⟨344, "DU/2003/535"⟩, ⟨347, "DU/2003/507"⟩, ⟨350, "DU/2003/789"⟩, ⟨370, "DU/2003/1268"⟩, ⟨376, "DU/2003/2255"⟩, ⟨379, "DU/2004/95"⟩, ⟨383, "DU/2003/2221"⟩, ⟨389, "DU/2004/535"⟩, ⟨390, "DU/2004/386"⟩, ⟨394, "DU/2004/593"⟩, ⟨406, "DU/2004/622"⟩, ⟨425, "DU/2004/897"⟩, ⟨438, "DU/2004/1546"⟩, ⟨449, "DU/2000/1037"⟩, ⟨458, "DU/2004/2135"⟩, ⟨461, "DU/2004/2702"⟩, ⟨473, "DU/2005/1249"⟩, ⟨476, "DU/2005/1414"⟩, ⟨485, "DU/2005/1398"⟩, ⟨505, "DU/2006/127"⟩, ⟨512, "DU/2006/379"⟩, ⟨515, "DU/2006/1045"⟩, ⟨529, "DU/2006/1225"⟩, ⟨536, "DU/2006/1635"⟩, ⟨537, "DU/2007/849"⟩, ⟨540, "DU/2007/850"⟩, ⟨541, "DU/2007/859"⟩, ⟨557, "DU/2007/1033"⟩, ⟨561, "DU/2007/1378"⟩, ⟨564, "DU/2008/730"⟩, ⟨571, "DU/2008/1459"⟩, ⟨574, "DU/2009/157"⟩, ⟨579, "DU/2009/741"⟩, ⟨580, "DU/2009/1540"⟩, ⟨589, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨74, "DU/2010/278"⟩, ⟨91, "DU/1994/96"⟩, ⟨98, "DU/1996/410"⟩, ⟨139, "DU/1997/882"⟩, ⟨255, "DU/2001/628"⟩, ⟨274, "DU/2001/679"⟩, ⟨310, "DU/2001/1450"⟩, ⟨339, "DU/2002/1671"⟩, ⟨356, "DU/2003/1151"⟩, ⟨366, "DU/2003/1188"⟩, ⟨369, "DU/2003/1299"⟩, ⟨373, "DU/2003/2217"⟩, ⟨380, "DU/2004/94"⟩, ⟨386, "DU/2004/574"⟩, ⟨410, "DU/2004/962"⟩, ⟨433, "DU/2004/1001"⟩, ⟨448, "DU/2004/1807"⟩, ⟨467, "DU/2005/289"⟩, ⟨470, "DU/2005/491"⟩, ⟨489, "DU/2005/1494"⟩, ⟨502, "DU/2005/1495"⟩, ⟨544, "DU/2007/921"⟩, ⟨619, "DU/2000/1191"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_622
