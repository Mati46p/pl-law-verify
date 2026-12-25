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
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/939"⟩, ⟨6, "DU/2012/855"⟩, ⟨7, "DU/2011/1175"⟩, ⟨8, "DU/2005/1538"⟩, ⟨9, "DU/2000/1099"⟩, ⟨10, "DU/2005/1538"⟩, ⟨11, "DU/2004/1546"⟩, ⟨12, "DU/2015/1844"⟩, ⟨13, "DU/2015/1844"⟩, ⟨14, "DU/2005/1538"⟩, ⟨15, "DU/2005/1538"⟩, ⟨16, "DU/2002/1178"⟩, ⟨31, "DU/1991/91"⟩, ⟨37, "DU/1982/145"⟩, ⟨37, "DU/1996/475"⟩, ⟨39, "DU/2018/646"⟩, ⟨40, "DU/2018/646"⟩, ⟨47, "DU/1997/741"⟩, ⟨48, "DU/2012/1529"⟩, ⟨49, "DU/2009/1540"⟩, ⟨50, "DU/1984/97"⟩, ⟨51, "DU/1989/104"⟩, ⟨52, "DU/2018/646"⟩, ⟨53, "DU/2018/646"⟩, ⟨54, "DU/2018/646"⟩, ⟨55, "DU/2004/535"⟩, ⟨58, "DU/2004/535"⟩, ⟨59, "DU/2011/715"⟩, ⟨60, "DU/2023/1285"⟩, ⟨61, "DU/2025/146"⟩, ⟨68, "DU/1994/591"⟩, ⟨71, "DU/2023/326"⟩, ⟨72, "DU/2023/326"⟩, ⟨73, "DU/2023/326"⟩, ⟨74, "DU/2023/326"⟩, ⟨88, "DU/1997/553"⟩, ⟨92, "DU/2000/1037"⟩, ⟨114, "DU/2011/1175"⟩, ⟨116, "DU/2005/1538"⟩, ⟨119, "DU/2005/1538"⟩, ⟨131, "DU/2023/326"⟩, ⟨132, "DU/2015/1844"⟩, ⟨136, "DU/2011/1175"⟩, ⟨137, "DU/2005/1538"⟩, ⟨139, "DU/2005/1538"⟩, ⟨165, "DU/2006/1592"⟩, ⟨182, "DU/1997/679"⟩, ⟨184, "DU/2000/306"⟩, ⟨185, "DU/1981/101"⟩, ⟨185, "DU/1982/214"⟩, ⟨187, "DU/1996/492"⟩, ⟨205, "DU/2016/1947"⟩, ⟨210, "DU/1960/168"⟩, ⟨213, "DU/1997/939"⟩, ⟨252, "DU/2022/655"⟩, ⟨392, "DU/2017/648"⟩, ⟨418, "DU/2011/1175"⟩, ⟨427, "DU/2011/1175"⟩, ⟨449, "DU/2009/1240"⟩, ⟨475, "DU/1997/939"⟩, ⟨526, "DU/1960/168"⟩, ⟨574, "DU/1994/591"⟩, ⟨644, "DU/2005/1539"⟩, ⟨710, "DU/1960/168"⟩, ⟨759, "DU/1960/168"⟩, ⟨773, "DU/2009/1240"⟩, ⟨806, "DU/1997/939"⟩, ⟨925, "DU/1997/555"⟩, ⟨931, "DU/2024/1221"⟩, ⟨932, "DU/2019/125"⟩, ⟨947, "DU/2010/1228"⟩, ⟨969, "DU/1997/555"⟩, ⟨983, "DU/1997/555"⟩, ⟨1000, "DU/2006/708"⟩, ⟨1001, "DU/2002/676"⟩, ⟨1002, "DU/2016/1947"⟩, ⟨1004, "DU/2006/1119"⟩, ⟨1006, "DU/1995/59"⟩, ⟨1009, "DU/2009/1540"⟩, ⟨1010, "DU/1920/178"⟩, ⟨1012, "DU/2010/1228"⟩, ⟨1027, "DU/2010/1228"⟩, ⟨1050, "DU/2010/1228"⟩, ⟨1065, "DU/2010/1228"⟩, ⟨1087, "DU/2010/1228"⟩, ⟨1093, "DU/2010/1228"⟩, ⟨1096, "DU/2010/1228"⟩, ⟨1104, "DU/2010/1228"⟩, ⟨1124, "DU/2011/1371"⟩, ⟨1148, "DU/1960/168"⟩, ⟨1151, "DU/1997/553"⟩, ⟨1164, "DU/1960/168"⟩, ⟨1179, "DU/2018/646"⟩, ⟨1180, "DU/1982/145"⟩, ⟨1183, "DU/1997/553"⟩, ⟨1205, "DU/2018/723"⟩, ⟨1232, "DU/2018/646"⟩, ⟨1235, "DU/1997/553"⟩, ⟨1257, "DU/2018/723"⟩, ⟨1285, "DU/2018/646"⟩, ⟨1290, "DU/2002/1178"⟩, ⟨1327, "DU/2002/1204"⟩, ⟨1341, "DU/1997/553"⟩, ⟨1342, "DU/1960/168"⟩, ⟨1365, "DU/2012/1529"⟩, ⟨1369, "DU/2012/1529"⟩, ⟨1370, "DU/2012/1529"⟩, ⟨1376, "DU/2012/1529"⟩, ⟨1392, "DU/2018/646"⟩, ⟨1457, "DU/2002/1178"⟩, ⟨1459, "DU/2006/1119"⟩, ⟨1519, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1550, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_723
