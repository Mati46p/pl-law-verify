import PlLaw.Ext

/-! DU/2019/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/320" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/168" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/1027" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2008/1414" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/741" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2012/891" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/781" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨14, "DU/1961/320"⟩, ⟨15, "DU/1966/151"⟩, ⟨16, "DU/1974/141"⟩, ⟨28, "DU/1982/19"⟩, ⟨29, "DU/1982/124"⟩, ⟨30, "DU/1982/145"⟩, ⟨31, "DU/1982/147"⟩, ⟨34, "DU/1982/210"⟩, ⟨35, "DU/1982/230"⟩, ⟨38, "DU/1983/173"⟩, ⟨47, "DU/1985/60"⟩, ⟨58, "DU/1985/91"⟩, ⟨59, "DU/1987/123"⟩, ⟨60, "DU/1989/163"⟩, ⟨61, "DU/1991/91"⟩, ⟨62, "DU/1991/131"⟩, ⟨63, "DU/1991/236"⟩, ⟨64, "DU/1991/335"⟩, ⟨65, "DU/1991/351"⟩, ⟨68, "DU/1991/400"⟩, ⟨69, "DU/1991/425"⟩, ⟨72, "DU/1991/493"⟩, ⟨78, "DU/1992/450"⟩, ⟨81, "DU/1994/36"⟩, ⟨82, "DU/1994/214"⟩, ⟨83, "DU/1994/163"⟩, ⟨86, "DU/1994/414"⟩, ⟨87, "DU/1994/535"⟩, ⟨92, "DU/1994/627"⟩, ⟨95, "DU/1995/439"⟩, ⟨146, "DU/1995/702"⟩, ⟨147, "DU/1995/713"⟩, ⟨150, "DU/1996/395"⟩, ⟨154, "DU/1996/475"⟩, ⟨158, "DU/1996/492"⟩, ⟨161, "DU/1996/622"⟩, ⟨162, "DU/1997/152"⟩, ⟨165, "DU/1997/348"⟩, ⟨168, "DU/1997/553"⟩, ⟨169, "DU/1997/602"⟩, ⟨175, "DU/1997/681"⟩, ⟨176, "DU/1997/776"⟩, ⟨185, "DU/1997/926"⟩, ⟨198, "DU/1997/938"⟩, ⟨199, "DU/1997/939"⟩, ⟨210, "DU/1998/887"⟩, ⟨211, "DU/1998/1118"⟩, ⟨212, "DU/2000/69"⟩, ⟨213, "DU/2000/580"⟩, ⟨214, "DU/2001/18"⟩, ⟨215, "DU/2000/1252"⟩, ⟨216, "DU/2001/42"⟩, ⟨217, "DU/2001/43"⟩, ⟨218, "DU/2001/168"⟩, ⟨219, "DU/2002/110"⟩, ⟨223, "DU/2001/1071"⟩, ⟨226, "DU/2001/906"⟩, ⟨229, "DU/2001/1353"⟩, ⟨232, "DU/2001/1371"⟩, ⟨246, "DU/2002/1112"⟩, ⟨250, "DU/2002/1069"⟩, ⟨251, "DU/2002/1204"⟩, ⟨257, "DU/2003/717"⟩, ⟨264, "DU/2003/789"⟩, ⟨267, "DU/2003/1152"⟩, ⟨276, "DU/2003/1143"⟩, ⟨279, "DU/2003/1568"⟩, ⟨286, "DU/2003/1936"⟩, ⟨287, "DU/2003/2255"⟩, ⟨302, "DU/2004/593"⟩, ⟨309, "DU/2004/881"⟩, ⟨328, "DU/2004/1252"⟩, ⟨329, "DU/2004/1291"⟩, ⟨330, "DU/2004/1546"⟩, ⟨356, "DU/2004/2135"⟩, ⟨382, "DU/2004/2702"⟩, ⟨383, "DU/2005/114"⟩, ⟨386, "DU/2005/565"⟩, ⟨393, "DU/2005/728"⟩, ⟨394, "DU/2005/1493"⟩, ⟨397, "DU/2005/1538"⟩, ⟨419, "DU/2006/1119"⟩, ⟨420, "DU/2006/1199"⟩, ⟨421, "DU/2006/1410"⟩, ⟨427, "DU/2007/136"⟩, ⟨430, "DU/2007/590"⟩, ⟨431, "DU/2007/850"⟩, ⟨432, "DU/2007/1378"⟩, ⟨438, "DU/2008/1414"⟩, ⟨439, "DU/2009/417"⟩, ⟨452, "DU/2008/1505"⟩, ⟨453, "DU/2009/157"⟩, ⟨454, "DU/2012/161"⟩, ⟨458, "DU/2009/741"⟩, ⟨465, "DU/2009/1070"⟩, ⟨468, "DU/2012/855"⟩, ⟨472, "DU/2010/489"⟩, ⟨473, "DU/2010/530"⟩, ⟨480, "DU/2010/1131"⟩, ⟨487, "DU/2010/1427"⟩, ⟨496, "DU/2011/13"⟩, ⟨497, "DU/2011/235"⟩, ⟨498, "DU/2011/654"⟩, ⟨502, "DU/2011/657"⟩, ⟨510, "DU/2011/714"⟩, ⟨513, "DU/2011/715"⟩, ⟨514, "DU/2011/887"⟩, ⟨520, "DU/2011/1092"⟩, ⟨521, "DU/2011/1240"⟩, ⟨525, "DU/2011/1241"⟩, ⟨529, "DU/2011/1175"⟩, ⟨532, "DU/2011/1203"⟩, ⟨533, "DU/2011/1367"⟩, ⟨534, "DU/2012/891"⟩, ⟨535, "DU/2012/1068"⟩, ⟨536, "DU/2013/21"⟩, ⟨539, "DU/2013/1289"⟩, ⟨540, "DU/2013/1635"⟩, ⟨544, "DU/2014/827"⟩, ⟨545, "DU/2014/1146"⟩, ⟨546, "DU/2014/1200"⟩, ⟨547, "DU/2014/1741"⟩, ⟨559, "DU/2014/1822"⟩, ⟨560, "DU/2014/1863"⟩, ⟨565, "DU/2015/222"⟩, ⟨566, "DU/2015/478"⟩, ⟨567, "DU/2015/693"⟩, ⟨573, "DU/2015/1223"⟩, ⟨574, "DU/2015/1087"⟩, ⟨577, "DU/2015/1358"⟩, ⟨578, "DU/2015/1844"⟩, ⟨594, "DU/2015/1712"⟩, ⟨595, "DU/2015/1777"⟩, ⟨598, "DU/2016/195"⟩, ⟨612, "DU/2016/781"⟩, ⟨625, "DU/2016/862"⟩, ⟨626, "DU/2016/996"⟩, ⟨630, "DU/2016/1920"⟩, ⟨638, "DU/2016/1947"⟩, ⟨649, "DU/2017/59"⟩, ⟨652, "DU/2016/2261"⟩, ⟨653, "DU/2016/2259"⟩, ⟨654, "DU/2016/2260"⟩, ⟨655, "DU/2017/648"⟩, ⟨658, "DU/2017/708"⟩, ⟨659, "DU/2017/1051"⟩, ⟨667, "DU/2017/1089"⟩, ⟨670, "DU/2017/2217"⟩, ⟨671, "DU/2018/723"⟩, ⟨674, "DU/2018/647"⟩, ⟨675, "DU/2018/771"⟩, ⟨679, "DU/2018/957"⟩, ⟨680, "DU/2018/1000"⟩, ⟨687, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨283, "DU/2003/1750"⟩, ⟨295, "DU/2004/177"⟩, ⟨310, "DU/2004/1001"⟩, ⟨336, "DU/2004/1800"⟩, ⟨401, "DU/2006/1027"⟩, ⟨462, "DU/2009/975"⟩, ⟨607, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_730
