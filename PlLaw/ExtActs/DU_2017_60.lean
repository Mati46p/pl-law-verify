import PlLaw.Ext

/-! DU/2017/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/458" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1133" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1265" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2013/827" => .obowiazujacy
  | "DU/2014/7" => .obowiazujacy
  | "DU/2014/811" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/357" => .obowiazujacy
  | "DU/2016/1010" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2024/1933" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/59"⟩, ⟨1, "DU/1985/91"⟩, ⟨1, "DU/1989/163"⟩, ⟨1, "DU/1991/350"⟩, ⟨1, "DU/1991/425"⟩, ⟨1, "DU/1994/83"⟩, ⟨1, "DU/1995/713"⟩, ⟨1, "DU/1997/539"⟩, ⟨1, "DU/1997/779"⟩, ⟨1, "DU/2000/1118"⟩, ⟨1, "DU/2002/110"⟩, ⟨1, "DU/2002/676"⟩, ⟨1, "DU/2002/1956"⟩, ⟨1, "DU/2003/789"⟩, ⟨1, "DU/2004/95"⟩, ⟨1, "DU/2004/880"⟩, ⟨1, "DU/2004/2507"⟩, ⟨1, "DU/2005/1485"⟩, ⟨1, "DU/2006/1045"⟩, ⟨1, "DU/2007/1280"⟩, ⟨1, "DU/2009/458"⟩, ⟨1, "DU/2009/1240"⟩, ⟨1, "DU/2010/523"⟩, ⟨1, "DU/2011/235"⟩, ⟨1, "DU/2011/887"⟩, ⟨1, "DU/2011/1368"⟩, ⟨1, "DU/2012/1512"⟩, ⟨1, "DU/2013/1265"⟩, ⟨1, "DU/2013/1635"⟩, ⟨1, "DU/2014/811"⟩, ⟨1, "DU/2015/349"⟩, ⟨1, "DU/2015/357"⟩, ⟨1, "DU/2016/35"⟩, ⟨1, "DU/2016/1010"⟩, ⟨11, "DU/1974/141"⟩, ⟨21, "DU/1982/19"⟩, ⟨52, "DU/1985/91"⟩, ⟨53, "DU/1989/92"⟩, ⟨58, "DU/1989/154"⟩, ⟨58, "DU/2017/59"⟩, ⟨59, "DU/1989/163"⟩, ⟨60, "DU/2017/59"⟩, ⟨65, "DU/1990/179"⟩, ⟨71, "DU/1990/462"⟩, ⟨72, "DU/1991/131"⟩, ⟨73, "DU/1991/350"⟩, ⟨75, "DU/2017/59"⟩, ⟨76, "DU/1991/351"⟩, ⟨79, "DU/1991/400"⟩, ⟨82, "DU/1991/425"⟩, ⟨410, "DU/1992/86"⟩, ⟨411, "DU/1992/254"⟩, ⟨419, "DU/1994/83"⟩, ⟨420, "DU/1994/600"⟩, ⟨420, "DU/2017/59"⟩, ⟨421, "DU/1995/439"⟩, ⟨426, "DU/1995/713"⟩, ⟨427, "DU/1997/24"⟩, ⟨430, "DU/1997/557"⟩, ⟨433, "DU/1997/602"⟩, ⟨436, "DU/1997/539"⟩, ⟨437, "DU/1997/593"⟩, ⟨438, "DU/1997/724"⟩, ⟨438, "DU/2017/59"⟩, ⟨439, "DU/1997/740"⟩, ⟨443, "DU/1997/779"⟩, ⟨444, "DU/1997/884"⟩, ⟨445, "DU/1998/887"⟩, ⟨448, "DU/1999/999"⟩, ⟨449, "DU/2000/1118"⟩, ⟨449, "DU/2017/59"⟩, ⟨450, "DU/2001/18"⟩, ⟨451, "DU/2000/1321"⟩, ⟨452, "DU/2001/86"⟩, ⟨462, "DU/2001/539"⟩, ⟨464, "DU/2002/110"⟩, ⟨466, "DU/2001/1070"⟩, ⟨467, "DU/2001/1071"⟩, ⟨468, "DU/2002/676"⟩, ⟨471, "DU/2002/1007"⟩, ⟨472, "DU/2002/1112"⟩, ⟨475, "DU/2002/1956"⟩, ⟨475, "DU/2017/59"⟩, ⟨476, "DU/2003/449"⟩, ⟨477, "DU/2003/789"⟩, ⟨480, "DU/2003/592"⟩, ⟨486, "DU/2003/873"⟩, ⟨488, "DU/2003/1176"⟩, ⟨489, "DU/2003/1568"⟩, ⟨499, "DU/2003/2255"⟩, ⟨506, "DU/2004/95"⟩, ⟨507, "DU/2004/535"⟩, ⟨512, "DU/2004/593"⟩, ⟨519, "DU/2004/880"⟩, ⟨527, "DU/2017/59"⟩, ⟨541, "DU/2017/59"⟩, ⟨542, "DU/2004/2135"⟩, ⟨545, "DU/2004/2507"⟩, ⟨552, "DU/2005/1399"⟩, ⟨553, "DU/2005/1485"⟩, ⟨556, "DU/2006/708"⟩, ⟨557, "DU/2006/710"⟩, ⟨558, "DU/2006/1045"⟩, ⟨559, "DU/2006/1225"⟩, ⟨560, "DU/2017/59"⟩, ⟨565, "DU/2006/1410"⟩, ⟨566, "DU/2006/1354"⟩, ⟨567, "DU/2007/1280"⟩, ⟨568, "DU/2007/1378"⟩, ⟨569, "DU/2008/1458"⟩, ⟨570, "DU/2009/11"⟩, ⟨571, "DU/2017/59"⟩, ⟨571, "DU/2011/235"⟩, ⟨571, "DU/2011/654"⟩, ⟨571, "DU/2004/593"⟩, ⟨571, "DU/2003/873"⟩, ⟨572, "DU/2017/59"⟩, ⟨573, "DU/2009/458"⟩, ⟨574, "DU/2009/800"⟩, ⟨577, "DU/2009/1052"⟩, ⟨580, "DU/2009/1240"⟩, ⟨581, "DU/2017/59"⟩, ⟨583, "DU/2017/59"⟩, ⟨584, "DU/2012/855"⟩, ⟨586, "DU/2010/523"⟩, ⟨589, "DU/2010/857"⟩, ⟨590, "DU/2011/13"⟩, ⟨591, "DU/2011/151"⟩, ⟨592, "DU/2017/59"⟩, ⟨595, "DU/2011/235"⟩, ⟨598, "DU/2011/814"⟩, ⟨628, "DU/1982/19"⟩, ⟨634, "DU/1982/19"⟩, ⟨640, "DU/1982/19"⟩, ⟨651, "DU/2011/981"⟩, ⟨654, "DU/2011/887"⟩, ⟨659, "DU/2011/1133"⟩, ⟨660, "DU/2011/1368"⟩, ⟨663, "DU/2011/1203"⟩, ⟨664, "DU/2012/1068"⟩, ⟨665, "DU/2012/1512"⟩, ⟨666, "DU/2013/455"⟩, ⟨667, "DU/2013/827"⟩, ⟨680, "DU/2013/1265"⟩, ⟨681, "DU/2013/1304"⟩, ⟨681, "DU/2017/59"⟩, ⟨682, "DU/2013/1635"⟩, ⟨683, "DU/2014/7"⟩, ⟨686, "DU/2013/1650"⟩, ⟨687, "DU/2014/811"⟩, ⟨692, "DU/2015/222"⟩, ⟨693, "DU/2015/266"⟩, ⟨697, "DU/2015/349"⟩, ⟨700, "DU/2015/357"⟩, ⟨701, "DU/2015/1569"⟩, ⟨702, "DU/2016/64"⟩, ⟨705, "DU/2016/35"⟩, ⟨711, "DU/2016/195"⟩, ⟨715, "DU/2016/1010"⟩, ⟨716, "DU/2017/59"⟩, ⟨1046, "DU/2018/2245"⟩, ⟨1388, "DU/1991/234"⟩, ⟨1428, "DU/1991/234"⟩, ⟨1452, "DU/1982/19"⟩, ⟨1503, "DU/1974/141"⟩, ⟨1504, "DU/2008/1458"⟩, ⟨1524, "DU/2008/1458"⟩, ⟨1543, "DU/2008/1458"⟩, ⟨1590, "DU/2008/1458"⟩, ⟨1601, "DU/2008/1458"⟩, ⟨1612, "DU/2008/1458"⟩, ⟨1635, "DU/2017/2203"⟩, ⟨1647, "DU/2009/458"⟩, ⟨1770, "DU/2018/2245"⟩, ⟨1770, "DU/2022/1116"⟩, ⟨1770, "DU/2023/2005"⟩, ⟨1770, "DU/2024/1933"⟩, ⟨1772, "DU/2024/1933"⟩, ⟨1800, "DU/2022/1116"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1967/220"⟩, ⟨1, "DU/2001/298"⟩, ⟨1, "DU/2003/1154"⟩, ⟨1, "DU/2003/1750"⟩, ⟨3, "DU/1967/220"⟩, ⟨455, "DU/2001/298"⟩, ⟨463, "DU/2001/679"⟩, ⟨465, "DU/2001/1229"⟩, ⟨487, "DU/2003/1154"⟩, ⟨490, "DU/2003/1750"⟩, ⟨498, "DU/2003/2217"⟩, ⟨518, "DU/2004/872"⟩, ⟨520, "DU/2004/1001"⟩, ⟨548, "DU/2005/1365"⟩, ⟨585, "DU/2010/278"⟩, ⟨714, "DU/2016/352"⟩, ⟨1804, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_60
