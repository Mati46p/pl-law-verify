import PlLaw.Ext

/-! DU/2004/1546: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1546
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2015/1844"⟩, ⟨6, "DU/1997/934"⟩, ⟨7, "DU/2004/1207"⟩, ⟨12, "DU/1997/939"⟩, ⟨15, "DU/2000/1099"⟩, ⟨20, "DU/2005/1538"⟩, ⟨21, "DU/2005/1539"⟩, ⟨22, "DU/2005/1537"⟩, ⟨23, "DU/1994/591"⟩, ⟨64, "DU/2015/1844"⟩, ⟨66, "DU/1997/934"⟩, ⟨67, "DU/2000/1099"⟩, ⟨89, "DU/1997/939"⟩, ⟨90, "DU/1997/939"⟩, ⟨91, "DU/1997/939"⟩, ⟨142, "DU/2018/646"⟩, ⟨143, "DU/2018/649"⟩, ⟨225, "DU/2009/1540"⟩, ⟨225, "DU/1964/93"⟩, ⟨271, "DU/2018/2215"⟩, ⟨285, "DU/2018/2215"⟩, ⟨404, "DU/2018/2215"⟩, ⟨510, "DU/1997/926"⟩, ⟨586, "DU/2018/2215"⟩, ⟨601, "DU/2005/565"⟩, ⟨647, "DU/2000/1037"⟩, ⟨682, "DU/1960/168"⟩, ⟨758, "DU/1997/741"⟩, ⟨836, "DU/2000/1037"⟩, ⟨842, "DU/1997/934"⟩, ⟨844, "DU/2015/1844"⟩, ⟨845, "DU/2015/1844"⟩, ⟨849, "DU/2000/1037"⟩, ⟨989, "DU/2000/1037"⟩, ⟨1007, "DU/2015/1844"⟩, ⟨1008, "DU/2015/1844"⟩, ⟨1058, "DU/2012/1529"⟩, ⟨1058, "DU/2020/2320"⟩, ⟨1072, "DU/2000/1037"⟩, ⟨1073, "DU/1964/93"⟩, ⟨1092, "DU/2000/1037"⟩, ⟨1275, "DU/1994/163"⟩, ⟨1334, "DU/2018/2215"⟩, ⟨1336, "DU/2018/2215"⟩, ⟨1342, "DU/2018/2215"⟩, ⟨1343, "DU/2018/2215"⟩, ⟨1356, "DU/2000/1037"⟩, ⟨1372, "DU/2000/1037"⟩, ⟨1393, "DU/2000/1037"⟩, ⟨1400, "DU/2015/1844"⟩, ⟨1404, "DU/2000/1037"⟩, ⟨1607, "DU/2000/1037"⟩, ⟨1613, "DU/2000/1037"⟩, ⟨1675, "DU/1997/926"⟩, ⟨1695, "DU/2000/1037"⟩, ⟨1700, "DU/2000/1037"⟩, ⟨1730, "DU/2000/1037"⟩, ⟨1763, "DU/2018/646"⟩, ⟨1816, "DU/2000/1037"⟩, ⟨1852, "DU/1964/296"⟩, ⟨1927, "DU/1964/296"⟩, ⟨2004, "DU/2004/871"⟩, ⟨2009, "DU/1964/93"⟩, ⟨2087, "DU/1964/296"⟩, ⟨2232, "DU/1997/940"⟩, ⟨2340, "DU/2018/2215"⟩, ⟨2341, "DU/2018/2215"⟩, ⟨2349, "DU/2018/2215"⟩, ⟨2358, "DU/2018/2215"⟩, ⟨2389, "DU/1996/561"⟩, ⟨2790, "DU/1994/414"⟩, ⟨2846, "DU/2018/2215"⟩, ⟨2850, "DU/2018/2215"⟩, ⟨2865, "DU/2018/2215"⟩, ⟨3350, "DU/2019/1572"⟩, ⟨3936, "DU/1964/93"⟩, ⟨4143, "DU/2004/1205"⟩, ⟨4143, "DU/2018/2215"⟩, ⟨4201, "DU/2018/646"⟩, ⟨4267, "DU/2018/2215"⟩, ⟨4268, "DU/2018/2215"⟩, ⟨4445, "DU/2000/1037"⟩, ⟨4578, "DU/2018/2215"⟩, ⟨4595, "DU/2007/850"⟩, ⟨5188, "DU/2018/649"⟩, ⟨5292, "DU/2018/649"⟩, ⟨5425, "DU/2016/1947"⟩, ⟨5427, "DU/1995/59"⟩, ⟨5433, "DU/2002/676"⟩, ⟨5434, "DU/2006/708"⟩, ⟨5435, "DU/1990/179"⟩, ⟨5436, "DU/1990/462"⟩, ⟨5437, "DU/2001/1353"⟩, ⟨5439, "DU/2013/1289"⟩, ⟨5441, "DU/2007/331"⟩, ⟨5443, "DU/2019/1572"⟩, ⟨5444, "DU/1996/491"⟩, ⟨5449, "DU/2010/530"⟩, ⟨5450, "DU/2017/648"⟩, ⟨5451, "DU/1997/926"⟩, ⟨5453, "DU/2002/676"⟩, ⟨5454, "DU/2006/708"⟩, ⟨5455, "DU/1990/179"⟩, ⟨5456, "DU/1990/462"⟩, ⟨5457, "DU/2001/1353"⟩, ⟨5458, "DU/1996/491"⟩, ⟨5459, "DU/2018/723"⟩, ⟨5471, "DU/2018/723"⟩, ⟨5472, "DU/2006/1119"⟩, ⟨5488, "DU/2000/1037"⟩, ⟨5531, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5629, "DU/1997/933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1546
