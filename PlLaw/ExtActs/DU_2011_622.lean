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
  | "DU/1997/724" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1982/210"⟩, ⟨8, "DU/1982/124"⟩, ⟨16, "DU/1982/145"⟩, ⟨24, "DU/1982/230"⟩, ⟨31, "DU/1991/24"⟩, ⟨34, "DU/1991/91"⟩, ⟨46, "DU/1991/131"⟩, ⟨49, "DU/1991/350"⟩, ⟨65, "DU/1991/425"⟩, ⟨68, "DU/1991/444"⟩, ⟨72, "DU/1992/86"⟩, ⟨88, "DU/1995/713"⟩, ⟨97, "DU/1996/622"⟩, ⟨100, "DU/1997/152"⟩, ⟨105, "DU/1997/484"⟩, ⟨108, "DU/1997/602"⟩, ⟨113, "DU/1997/741"⟩, ⟨119, "DU/1997/740"⟩, ⟨122, "DU/1997/934"⟩, ⟨131, "DU/1997/926"⟩, ⟨150, "DU/1998/930"⟩, ⟨153, "DU/2000/1037"⟩, ⟨157, "DU/2000/1099"⟩, ⟨160, "DU/2001/25"⟩, ⟨161, "DU/2001/44"⟩, ⟨164, "DU/2001/43"⟩, ⟨167, "DU/2001/86"⟩, ⟨180, "DU/1997/724"⟩, ⟨199, "DU/1997/724"⟩, ⟨217, "DU/1997/724"⟩, ⟨240, "DU/1997/724"⟩, ⟨253, "DU/2001/639"⟩, ⟨256, "DU/2001/761"⟩, ⟨265, "DU/2001/734"⟩, ⟨281, "DU/2001/1371"⟩, ⟨297, "DU/2001/1381"⟩, ⟨310, "DU/2002/1007"⟩, ⟨321, "DU/2002/1112"⟩, ⟨328, "DU/2002/1661"⟩, ⟨341, "DU/2003/535"⟩, ⟨344, "DU/2003/507"⟩, ⟨347, "DU/2003/789"⟩, ⟨365, "DU/2003/1268"⟩, ⟨371, "DU/2003/2255"⟩, ⟨374, "DU/2004/95"⟩, ⟨378, "DU/2003/2221"⟩, ⟨384, "DU/2004/535"⟩, ⟨385, "DU/2004/386"⟩, ⟨389, "DU/2004/593"⟩, ⟨401, "DU/2004/622"⟩, ⟨420, "DU/2004/897"⟩, ⟨433, "DU/2004/1546"⟩, ⟨453, "DU/2004/2135"⟩, ⟨456, "DU/2004/2702"⟩, ⟨468, "DU/2005/1249"⟩, ⟨471, "DU/2005/1414"⟩, ⟨480, "DU/2005/1398"⟩, ⟨490, "DU/2005/1538"⟩, ⟨500, "DU/2006/127"⟩, ⟨507, "DU/2006/379"⟩, ⟨510, "DU/2006/1045"⟩, ⟨524, "DU/2006/1225"⟩, ⟨531, "DU/2006/1635"⟩, ⟨532, "DU/2007/849"⟩, ⟨535, "DU/2007/850"⟩, ⟨536, "DU/2007/859"⟩, ⟨552, "DU/2007/1033"⟩, ⟨556, "DU/2007/1378"⟩, ⟨559, "DU/2008/730"⟩, ⟨566, "DU/2008/1459"⟩, ⟨569, "DU/2009/157"⟩, ⟨574, "DU/2009/741"⟩, ⟨575, "DU/2009/1540"⟩, ⟨584, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/1994/96"⟩, ⟨94, "DU/1996/410"⟩, ⟨135, "DU/1997/882"⟩, ⟨252, "DU/2001/628"⟩, ⟨271, "DU/2001/679"⟩, ⟨307, "DU/2001/1450"⟩, ⟨336, "DU/2002/1671"⟩, ⟨353, "DU/2003/1151"⟩, ⟨361, "DU/2003/1188"⟩, ⟨364, "DU/2003/1299"⟩, ⟨368, "DU/2003/2217"⟩, ⟨375, "DU/2004/94"⟩, ⟨381, "DU/2004/574"⟩, ⟨405, "DU/2004/962"⟩, ⟨428, "DU/2004/1001"⟩, ⟨443, "DU/2004/1807"⟩, ⟨462, "DU/2005/289"⟩, ⟨465, "DU/2005/491"⟩, ⟨484, "DU/2005/1494"⟩, ⟨497, "DU/2005/1495"⟩, ⟨539, "DU/2007/921"⟩, ⟨613, "DU/2000/1191"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_622
