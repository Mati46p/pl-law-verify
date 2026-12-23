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
def okRefs : List ExtRef := [⟨0, "DU/2017/59"⟩, ⟨11, "DU/1974/141"⟩, ⟨21, "DU/1982/19"⟩, ⟨51, "DU/1985/91"⟩, ⟨52, "DU/1989/92"⟩, ⟨57, "DU/1989/154"⟩, ⟨58, "DU/1989/163"⟩, ⟨64, "DU/1990/179"⟩, ⟨70, "DU/1990/462"⟩, ⟨71, "DU/1991/131"⟩, ⟨72, "DU/1991/350"⟩, ⟨75, "DU/1991/351"⟩, ⟨78, "DU/1991/400"⟩, ⟨81, "DU/1991/425"⟩, ⟨396, "DU/1992/86"⟩, ⟨397, "DU/1992/254"⟩, ⟨405, "DU/1994/83"⟩, ⟨406, "DU/1994/600"⟩, ⟨407, "DU/1995/439"⟩, ⟨412, "DU/1995/713"⟩, ⟨413, "DU/1997/24"⟩, ⟨416, "DU/1997/557"⟩, ⟨419, "DU/1997/602"⟩, ⟨422, "DU/1997/539"⟩, ⟨423, "DU/1997/593"⟩, ⟨424, "DU/1997/724"⟩, ⟨425, "DU/1997/740"⟩, ⟨428, "DU/1997/779"⟩, ⟨429, "DU/1997/884"⟩, ⟨430, "DU/1998/887"⟩, ⟨433, "DU/1999/999"⟩, ⟨434, "DU/2000/1118"⟩, ⟨435, "DU/2001/18"⟩, ⟨436, "DU/2000/1321"⟩, ⟨437, "DU/2001/86"⟩, ⟨447, "DU/2001/539"⟩, ⟨449, "DU/2002/110"⟩, ⟨451, "DU/2001/1070"⟩, ⟨452, "DU/2001/1071"⟩, ⟨453, "DU/2002/676"⟩, ⟨456, "DU/2002/1007"⟩, ⟨457, "DU/2002/1112"⟩, ⟨460, "DU/2002/1956"⟩, ⟨461, "DU/2003/449"⟩, ⟨462, "DU/2003/789"⟩, ⟨465, "DU/2003/592"⟩, ⟨471, "DU/2003/873"⟩, ⟨473, "DU/2003/1176"⟩, ⟨474, "DU/2003/1568"⟩, ⟨484, "DU/2003/2255"⟩, ⟨491, "DU/2004/95"⟩, ⟨492, "DU/2004/535"⟩, ⟨497, "DU/2004/593"⟩, ⟨504, "DU/2004/880"⟩, ⟨526, "DU/2004/2135"⟩, ⟨529, "DU/2004/2507"⟩, ⟨536, "DU/2005/1399"⟩, ⟨537, "DU/2005/1485"⟩, ⟨540, "DU/2006/708"⟩, ⟨541, "DU/2006/710"⟩, ⟨542, "DU/2006/1045"⟩, ⟨543, "DU/2006/1225"⟩, ⟨549, "DU/2006/1410"⟩, ⟨550, "DU/2006/1354"⟩, ⟨551, "DU/2007/1280"⟩, ⟨552, "DU/2007/1378"⟩, ⟨553, "DU/2008/1458"⟩, ⟨554, "DU/2009/11"⟩, ⟨557, "DU/2009/458"⟩, ⟨558, "DU/2009/800"⟩, ⟨561, "DU/2009/1052"⟩, ⟨564, "DU/2009/1240"⟩, ⟨568, "DU/2012/855"⟩, ⟨570, "DU/2010/523"⟩, ⟨573, "DU/2010/857"⟩, ⟨574, "DU/2011/13"⟩, ⟨575, "DU/2011/151"⟩, ⟨579, "DU/2011/235"⟩, ⟨582, "DU/2011/814"⟩, ⟨631, "DU/2011/981"⟩, ⟨634, "DU/2011/887"⟩, ⟨639, "DU/2011/1133"⟩, ⟨640, "DU/2011/1368"⟩, ⟨643, "DU/2011/1203"⟩, ⟨644, "DU/2012/1068"⟩, ⟨645, "DU/2012/1512"⟩, ⟨646, "DU/2013/455"⟩, ⟨647, "DU/2013/827"⟩, ⟨660, "DU/2013/1265"⟩, ⟨661, "DU/2013/1304"⟩, ⟨662, "DU/2013/1635"⟩, ⟨663, "DU/2014/7"⟩, ⟨666, "DU/2013/1650"⟩, ⟨667, "DU/2014/811"⟩, ⟨672, "DU/2015/222"⟩, ⟨673, "DU/2015/266"⟩, ⟨677, "DU/2015/349"⟩, ⟨680, "DU/2015/357"⟩, ⟨681, "DU/2015/1569"⟩, ⟨682, "DU/2016/64"⟩, ⟨685, "DU/2016/35"⟩, ⟨691, "DU/2016/195"⟩, ⟨695, "DU/2016/1010"⟩, ⟨696, "DU/2017/59"⟩, ⟨1037, "DU/2018/2245"⟩, ⟨1090, "DU/2018/2245"⟩, ⟨1392, "DU/1991/234"⟩, ⟨1434, "DU/1991/234"⟩, ⟨1459, "DU/1982/19"⟩, ⟨1509, "DU/1974/141"⟩, ⟨1510, "DU/2008/1458"⟩, ⟨1534, "DU/2008/1458"⟩, ⟨1555, "DU/2008/1458"⟩, ⟨1605, "DU/2008/1458"⟩, ⟨1617, "DU/2008/1458"⟩, ⟨1628, "DU/2008/1458"⟩, ⟨1652, "DU/2017/2203"⟩, ⟨1667, "DU/2009/458"⟩, ⟨1806, "DU/2018/2245"⟩, ⟨1806, "DU/2022/1116"⟩, ⟨1806, "DU/2023/2005"⟩, ⟨1806, "DU/2024/1933"⟩, ⟨1808, "DU/2024/1933"⟩, ⟨1834, "DU/2022/1116"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1967/220"⟩, ⟨440, "DU/2001/298"⟩, ⟨448, "DU/2001/679"⟩, ⟨450, "DU/2001/1229"⟩, ⟨472, "DU/2003/1154"⟩, ⟨475, "DU/2003/1750"⟩, ⟨483, "DU/2003/2217"⟩, ⟨503, "DU/2004/872"⟩, ⟨505, "DU/2004/1001"⟩, ⟨532, "DU/2005/1365"⟩, ⟨569, "DU/2010/278"⟩, ⟨694, "DU/2016/352"⟩, ⟨1839, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_60
