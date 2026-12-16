import PlLaw.Ext

/-! DU/2018/723: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_723
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/850" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | "DU/2025/172" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/939"⟩, ⟨6, "DU/2012/855"⟩, ⟨7, "DU/2011/1175"⟩, ⟨8, "DU/2005/1538"⟩, ⟨9, "DU/2000/1099"⟩, ⟨10, "DU/2005/1538"⟩, ⟨11, "DU/2004/1546"⟩, ⟨12, "DU/2015/1844"⟩, ⟨13, "DU/2015/1844"⟩, ⟨14, "DU/2005/1538"⟩, ⟨15, "DU/2002/1178"⟩, ⟨30, "DU/1991/91"⟩, ⟨37, "DU/1982/145"⟩, ⟨37, "DU/1996/475"⟩, ⟨39, "DU/2018/646"⟩, ⟨40, "DU/2018/646"⟩, ⟨47, "DU/1997/741"⟩, ⟨48, "DU/2012/1529"⟩, ⟨49, "DU/2009/1540"⟩, ⟨50, "DU/1984/97"⟩, ⟨51, "DU/1989/104"⟩, ⟨52, "DU/2018/646"⟩, ⟨53, "DU/2018/646"⟩, ⟨54, "DU/2018/646"⟩, ⟨55, "DU/2004/535"⟩, ⟨58, "DU/2004/535"⟩, ⟨60, "DU/2011/715"⟩, ⟨60, "DU/2023/1285"⟩, ⟨60, "DU/2025/146"⟩, ⟨67, "DU/1994/591"⟩, ⟨70, "DU/2023/326"⟩, ⟨71, "DU/2023/326"⟩, ⟨72, "DU/2023/326"⟩, ⟨73, "DU/2023/326"⟩, ⟨87, "DU/1997/553"⟩, ⟨91, "DU/2000/1037"⟩, ⟨113, "DU/2011/1175"⟩, ⟨115, "DU/2005/1538"⟩, ⟨118, "DU/2005/1538"⟩, ⟨130, "DU/2023/326"⟩, ⟨131, "DU/2015/1844"⟩, ⟨135, "DU/2011/1175"⟩, ⟨136, "DU/2005/1538"⟩, ⟨139, "DU/2005/1538"⟩, ⟨165, "DU/2006/1592"⟩, ⟨183, "DU/1997/679"⟩, ⟨185, "DU/2000/306"⟩, ⟨186, "DU/1981/101"⟩, ⟨186, "DU/1982/214"⟩, ⟨188, "DU/1996/492"⟩, ⟨205, "DU/2016/1947"⟩, ⟨210, "DU/1960/168"⟩, ⟨213, "DU/1997/939"⟩, ⟨252, "DU/2022/655"⟩, ⟨393, "DU/2017/648"⟩, ⟨419, "DU/2011/1175"⟩, ⟨428, "DU/2011/1175"⟩, ⟨450, "DU/2009/1240"⟩, ⟨475, "DU/1997/939"⟩, ⟨528, "DU/1960/168"⟩, ⟨577, "DU/1994/591"⟩, ⟨647, "DU/2005/1539"⟩, ⟨713, "DU/1960/168"⟩, ⟨763, "DU/1960/168"⟩, ⟨778, "DU/2009/1240"⟩, ⟨805, "DU/1997/939"⟩, ⟨926, "DU/1997/555"⟩, ⟨931, "DU/2024/1221"⟩, ⟨947, "DU/2010/1228"⟩, ⟨970, "DU/1997/555"⟩, ⟨985, "DU/1997/555"⟩, ⟨1003, "DU/2006/708"⟩, ⟨1004, "DU/2002/676"⟩, ⟨1005, "DU/2016/1947"⟩, ⟨1007, "DU/2006/1119"⟩, ⟨1009, "DU/1995/59"⟩, ⟨1012, "DU/2009/1540"⟩, ⟨1012, "DU/1920/178"⟩, ⟨1013, "DU/2010/1228"⟩, ⟨1028, "DU/2010/1228"⟩, ⟨1052, "DU/2010/1228"⟩, ⟨1068, "DU/2010/1228"⟩, ⟨1090, "DU/2010/1228"⟩, ⟨1096, "DU/2010/1228"⟩, ⟨1099, "DU/2010/1228"⟩, ⟨1107, "DU/2010/1228"⟩, ⟨1152, "DU/1960/168"⟩, ⟨1155, "DU/1997/553"⟩, ⟨1168, "DU/1960/168"⟩, ⟨1183, "DU/2018/646"⟩, ⟨1184, "DU/1982/145"⟩, ⟨1187, "DU/1997/553"⟩, ⟨1210, "DU/2018/723"⟩, ⟨1236, "DU/2018/646"⟩, ⟨1239, "DU/1997/553"⟩, ⟨1262, "DU/2018/723"⟩, ⟨1289, "DU/2018/646"⟩, ⟨1294, "DU/2002/1178"⟩, ⟨1330, "DU/2002/1204"⟩, ⟨1344, "DU/1997/553"⟩, ⟨1345, "DU/1960/168"⟩, ⟨1368, "DU/2012/1529"⟩, ⟨1370, "DU/2012/1529"⟩, ⟨1371, "DU/2012/1529"⟩, ⟨1377, "DU/2012/1529"⟩, ⟨1393, "DU/2018/646"⟩, ⟨1462, "DU/2002/1178"⟩, ⟨1464, "DU/2006/1119"⟩, ⟨1503, "DU/2020/374"⟩, ⟨1537, "DU/2023/1723"⟩, ⟨1538, "DU/2023/1285"⟩, ⟨1539, "DU/2025/146"⟩, ⟨1542, "DU/2025/172"⟩, ⟨1545, "DU/2023/1843"⟩, ⟨1547, "DU/2024/850"⟩, ⟨1548, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1534, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_723
