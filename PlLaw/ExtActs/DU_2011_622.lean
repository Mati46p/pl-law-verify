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
  | "DU/2000/1071" => .uchylony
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
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2003/1848" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/95" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/962" => .uchylony
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1184" => .obowiazujacy
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1494" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2005/1496" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/1577" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2005/2008" => .uchylony
  | "DU/2005/289" => .uchylony
  | "DU/2005/491" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1191" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1834" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2006/857" => .uchylony
  | "DU/2006/992" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/1702" => .uchylony
  | "DU/2007/271" => .uchylony
  | "DU/2007/473" => .uchylony
  | "DU/2007/607" => .uchylony
  | "DU/2007/661" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2007/874" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1158" => .uchylony
  | "DU/2008/1159" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/291" => .uchylony
  | "DU/2008/293" => .obowiazujacy
  | "DU/2008/303" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/70" => .uchylony
  | "DU/2008/730" => .obowiazujacy
  | "DU/2008/849" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/120" => .obowiazujacy
  | "DU/2009/1217" => .uchylony
  | "DU/2009/1219" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1361" => .uchylony
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/1664" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2009/1775" => .uchylony
  | "DU/2009/1777" => .obowiazujacy
  | "DU/2009/337" => .obowiazujacy
  | "DU/2009/545" => .obowiazujacy
  | "DU/2009/65" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2009/7" => .uchylony
  | "DU/2009/741" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/1016" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1243" => .uchylony
  | "DU/2010/1307" => .obowiazujacy
  | "DU/2010/1384" => .uchylony
  | "DU/2010/1447" => .uchylony
  | "DU/2010/145" => .obowiazujacy
  | "DU/2010/1486" => .obowiazujacy
  | "DU/2010/1511" => .obowiazujacy
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2010/1593" => .obowiazujacy
  | "DU/2010/189" => .uchylony
  | "DU/2010/284" => .uchylony
  | "DU/2010/307" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/594" => .uchylony
  | "DU/2010/65" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2010/66" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/858" => .obowiazujacy
  | "DU/2010/914" => .uchylony
  | "DU/2011/143" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/170" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/459" => .obowiazujacy
  | "DU/2011/530" => .obowiazujacy
  | "DU/2011/531" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2011/585" => .obowiazujacy
  | "DU/2011/59" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨1, "DU/1982/210"⟩, ⟨8, "DU/1982/124"⟩, ⟨15, "DU/1982/145"⟩, ⟨22, "DU/1982/230"⟩, ⟨29, "DU/1991/24"⟩, ⟨32, "DU/1991/91"⟩, ⟨42, "DU/1991/131"⟩, ⟨45, "DU/1991/350"⟩, ⟨61, "DU/1991/425"⟩, ⟨64, "DU/2011/170"⟩, ⟨64, "DU/1991/444"⟩, ⟨68, "DU/2011/585"⟩, ⟨68, "DU/1992/86"⟩, ⟨84, "DU/1995/713"⟩, ⟨90, "DU/2009/1706"⟩, ⟨90, "DU/2010/1578"⟩, ⟨90, "DU/2011/235"⟩, ⟨93, "DU/1996/622"⟩, ⟨96, "DU/1997/152"⟩, ⟨101, "DU/1997/484"⟩, ⟨104, "DU/1997/602"⟩, ⟨109, "DU/1997/741"⟩, ⟨115, "DU/1997/740"⟩, ⟨118, "DU/2010/858"⟩, ⟨118, "DU/2010/1228"⟩, ⟨118, "DU/2011/398"⟩, ⟨118, "DU/1997/934"⟩, ⟨127, "DU/1997/926"⟩, ⟨146, "DU/1998/930"⟩, ⟨149, "DU/2000/1037"⟩, ⟨153, "DU/2010/530"⟩, ⟨153, "DU/2010/1228"⟩, ⟨153, "DU/2000/1099"⟩, ⟨156, "DU/2010/1228"⟩, ⟨156, "DU/2011/322"⟩, ⟨156, "DU/2001/25"⟩, ⟨157, "DU/2001/44"⟩, ⟨160, "DU/2001/43"⟩, ⟨163, "DU/2001/86"⟩, ⟨175, "DU/2010/1351"⟩, ⟨176, "DU/2009/666"⟩, ⟨176, "DU/2009/1664"⟩, ⟨176, "DU/2001/639"⟩, ⟨179, "DU/2001/761"⟩, ⟨179, "DU/2004/959"⟩, ⟨179, "DU/2005/565"⟩, ⟨179, "DU/2007/1238"⟩, ⟨188, "DU/2001/734"⟩, ⟨202, "DU/2001/1371"⟩, ⟨216, "DU/2001/1381"⟩, ⟨227, "DU/2002/1007"⟩, ⟨236, "DU/2002/1112"⟩, ⟨243, "DU/2002/1661"⟩, ⟨256, "DU/2003/535"⟩, ⟨259, "DU/2003/507"⟩, ⟨262, "DU/2003/789"⟩, ⟨268, "DU/2010/66"⟩, ⟨279, "DU/2003/1268"⟩, ⟨282, "DU/2009/120"⟩, ⟨285, "DU/2003/2255"⟩, ⟨288, "DU/2004/95"⟩, ⟨288, "DU/2008/1433"⟩, ⟨292, "DU/2008/303"⟩, ⟨292, "DU/2008/989"⟩, ⟨292, "DU/2010/1486"⟩, ⟨292, "DU/2003/2221"⟩, ⟨298, "DU/2004/535"⟩, ⟨299, "DU/2004/386"⟩, ⟨303, "DU/2004/593"⟩, ⟨315, "DU/2004/622"⟩, ⟨319, "DU/2005/1184"⟩, ⟨319, "DU/2006/1834"⟩, ⟨319, "DU/2007/1238"⟩, ⟨334, "DU/2009/799"⟩, ⟨334, "DU/2010/990"⟩, ⟨334, "DU/2004/897"⟩, ⟨345, "DU/2004/1546"⟩, ⟨355, "DU/2010/1593"⟩, ⟨355, "DU/2011/459"⟩, ⟨365, "DU/2004/2135"⟩, ⟨368, "DU/2004/2702"⟩, ⟨368, "DU/2006/722"⟩, ⟨368, "DU/2010/1228"⟩, ⟨377, "DU/2009/545"⟩, ⟨377, "DU/2011/143"⟩, ⟨380, "DU/2005/1249"⟩, ⟨383, "DU/2005/1414"⟩, ⟨383, "DU/2009/337"⟩, ⟨392, "DU/2010/1016"⟩, ⟨392, "DU/2010/1307"⟩, ⟨392, "DU/2011/531"⟩, ⟨392, "DU/2005/1398"⟩, ⟨396, "DU/2007/661"⟩, ⟨402, "DU/2005/1538"⟩, ⟨412, "DU/2006/127"⟩, ⟨419, "DU/2006/379"⟩, ⟨422, "DU/2006/1045"⟩, ⟨432, "DU/2010/1228"⟩, ⟨432, "DU/2010/1511"⟩, ⟨432, "DU/2006/1225"⟩, ⟨439, "DU/2006/1635"⟩, ⟨440, "DU/2007/849"⟩, ⟨440, "DU/2008/293"⟩, ⟨443, "DU/2007/850"⟩, ⟨443, "DU/2009/1777"⟩, ⟨443, "DU/2010/1228"⟩, ⟨443, "DU/2010/1590"⟩, ⟨444, "DU/2007/859"⟩, ⟨444, "DU/2010/145"⟩, ⟨447, "DU/2008/1056"⟩, ⟨447, "DU/2010/857"⟩, ⟨460, "DU/2007/1033"⟩, ⟨464, "DU/2007/1378"⟩, ⟨467, "DU/2008/730"⟩, ⟨474, "DU/2008/1459"⟩, ⟨474, "DU/2009/1241"⟩, ⟨474, "DU/2010/493"⟩, ⟨477, "DU/2009/157"⟩, ⟨482, "DU/2009/741"⟩, ⟨483, "DU/2009/1540"⟩, ⟨483, "DU/2010/857"⟩, ⟨492, "DU/2011/151"⟩, ⟨492, "DU/2011/530"⟩, ⟨521, "DU/2005/1538"⟩, ⟨521, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1071"⟩, ⟨1, "DU/2003/1848"⟩, ⟨8, "DU/2009/1188"⟩, ⟨15, "DU/2010/65"⟩, ⟨22, "DU/2007/473"⟩, ⟨29, "DU/2008/291"⟩, ⟨32, "DU/2008/1158"⟩, ⟨42, "DU/2003/1502"⟩, ⟨45, "DU/2010/307"⟩, ⟨61, "DU/2004/2572"⟩, ⟨64, "DU/2011/59"⟩, ⟨68, "DU/2011/397"⟩, ⟨83, "DU/2005/1947"⟩, ⟨83, "DU/1994/96"⟩, ⟨84, "DU/2005/1066"⟩, ⟨90, "DU/2009/1217"⟩, ⟨90, "DU/1996/410"⟩, ⟨93, "DU/2005/2008"⟩, ⟨96, "DU/2008/857"⟩, ⟨101, "DU/2003/1689"⟩, ⟨104, "DU/2005/908"⟩, ⟨109, "DU/2010/651"⟩, ⟨115, "DU/2005/1221"⟩, ⟨118, "DU/2010/189"⟩, ⟨127, "DU/2005/60"⟩, ⟨131, "DU/2006/1191"⟩, ⟨131, "DU/1997/882"⟩, ⟨153, "DU/2010/284"⟩, ⟨153, "DU/2011/551"⟩, ⟨156, "DU/2009/1219"⟩, ⟨157, "DU/2005/1577"⟩, ⟨160, "DU/2006/857"⟩, ⟨175, "DU/2010/1243"⟩, ⟨175, "DU/2001/628"⟩, ⟨176, "DU/2007/607"⟩, ⟨194, "DU/2001/679"⟩, ⟨202, "DU/2007/874"⟩, ⟨216, "DU/2008/271"⟩, ⟨224, "DU/2001/1450"⟩, ⟨236, "DU/2006/696"⟩, ⟨251, "DU/2002/1671"⟩, ⟨256, "DU/2009/1361"⟩, ⟨262, "DU/2007/94"⟩, ⟨268, "DU/2003/1151"⟩, ⟨275, "DU/2008/1159"⟩, ⟨275, "DU/2003/1188"⟩, ⟨278, "DU/2007/271"⟩, ⟨278, "DU/2003/1299"⟩, ⟨282, "DU/2003/2217"⟩, ⟨282, "DU/2005/1496"⟩, ⟨285, "DU/2006/992"⟩, ⟨289, "DU/2008/849"⟩, ⟨289, "DU/2004/94"⟩, ⟨292, "DU/2008/70"⟩, ⟨295, "DU/2004/574"⟩, ⟨299, "DU/2007/1702"⟩, ⟨303, "DU/2009/1362"⟩, ⟨319, "DU/2004/962"⟩, ⟨334, "DU/2009/65"⟩, ⟨340, "DU/2008/415"⟩, ⟨340, "DU/2004/1001"⟩, ⟨355, "DU/2010/1447"⟩, ⟨355, "DU/2004/1807"⟩, ⟨365, "DU/2008/1027"⟩, ⟨374, "DU/2005/289"⟩, ⟨377, "DU/2005/491"⟩, ⟨392, "DU/2010/594"⟩, ⟨396, "DU/2005/1494"⟩, ⟨402, "DU/2010/1384"⟩, ⟨409, "DU/2005/1495"⟩, ⟨432, "DU/2010/914"⟩, ⟨447, "DU/2007/921"⟩, ⟨447, "DU/2009/1775"⟩, ⟨464, "DU/2009/7"⟩, ⟨521, "DU/2000/1191"⟩, ⟨521, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_622
