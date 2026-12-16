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
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2015/1844"⟩, ⟨6, "DU/1997/934"⟩, ⟨7, "DU/2004/1207"⟩, ⟨12, "DU/1997/939"⟩, ⟨15, "DU/2000/1099"⟩, ⟨20, "DU/2005/1538"⟩, ⟨21, "DU/2005/1539"⟩, ⟨22, "DU/2005/1537"⟩, ⟨23, "DU/1994/591"⟩, ⟨62, "DU/2015/1844"⟩, ⟨64, "DU/1997/934"⟩, ⟨65, "DU/2000/1099"⟩, ⟨86, "DU/1997/939"⟩, ⟨87, "DU/1997/939"⟩, ⟨88, "DU/1997/939"⟩, ⟨141, "DU/2018/646"⟩, ⟨142, "DU/2018/649"⟩, ⟨222, "DU/1964/93"⟩, ⟨268, "DU/2018/2215"⟩, ⟨282, "DU/2018/2215"⟩, ⟨401, "DU/2018/2215"⟩, ⟨508, "DU/1997/926"⟩, ⟨585, "DU/2018/2215"⟩, ⟨600, "DU/2005/565"⟩, ⟨646, "DU/2000/1037"⟩, ⟨682, "DU/1960/168"⟩, ⟨756, "DU/1997/741"⟩, ⟨834, "DU/2000/1037"⟩, ⟨840, "DU/1997/934"⟩, ⟨842, "DU/2015/1844"⟩, ⟨843, "DU/2015/1844"⟩, ⟨848, "DU/2000/1037"⟩, ⟨990, "DU/2000/1037"⟩, ⟨1007, "DU/2015/1844"⟩, ⟨1008, "DU/2015/1844"⟩, ⟨1059, "DU/2012/1529"⟩, ⟨1059, "DU/2020/2320"⟩, ⟨1075, "DU/2000/1037"⟩, ⟨1076, "DU/1964/93"⟩, ⟨1095, "DU/2000/1037"⟩, ⟨1278, "DU/1994/163"⟩, ⟨1337, "DU/2018/2215"⟩, ⟨1339, "DU/2018/2215"⟩, ⟨1345, "DU/2018/2215"⟩, ⟨1346, "DU/2018/2215"⟩, ⟨1360, "DU/2000/1037"⟩, ⟨1376, "DU/2000/1037"⟩, ⟨1397, "DU/2000/1037"⟩, ⟨1404, "DU/2015/1844"⟩, ⟨1409, "DU/2000/1037"⟩, ⟨1612, "DU/2000/1037"⟩, ⟨1618, "DU/2000/1037"⟩, ⟨1680, "DU/1997/926"⟩, ⟨1700, "DU/2000/1037"⟩, ⟨1705, "DU/2000/1037"⟩, ⟨1735, "DU/2000/1037"⟩, ⟨1768, "DU/2018/646"⟩, ⟨1823, "DU/2000/1037"⟩, ⟨1858, "DU/1964/296"⟩, ⟨1930, "DU/1964/296"⟩, ⟨2006, "DU/2004/871"⟩, ⟨2011, "DU/1964/93"⟩, ⟨2089, "DU/1964/296"⟩, ⟨2232, "DU/1997/940"⟩, ⟨2341, "DU/2018/2215"⟩, ⟨2342, "DU/2018/2215"⟩, ⟨2351, "DU/2018/2215"⟩, ⟨2360, "DU/2018/2215"⟩, ⟨2729, "DU/1994/414"⟩, ⟨2786, "DU/2018/2215"⟩, ⟨2790, "DU/2018/2215"⟩, ⟨2805, "DU/2018/2215"⟩, ⟨3299, "DU/2019/1572"⟩, ⟨3884, "DU/1964/93"⟩, ⟨4092, "DU/2004/1205"⟩, ⟨4092, "DU/2018/2215"⟩, ⟨4152, "DU/2018/646"⟩, ⟨4220, "DU/2018/2215"⟩, ⟨4221, "DU/2018/2215"⟩, ⟨4400, "DU/2000/1037"⟩, ⟨4533, "DU/2018/2215"⟩, ⟨4550, "DU/2007/850"⟩, ⟨5141, "DU/2018/649"⟩, ⟨5246, "DU/2018/649"⟩, ⟨5379, "DU/2016/1947"⟩, ⟨5381, "DU/1995/59"⟩, ⟨5386, "DU/2002/676"⟩, ⟨5387, "DU/2006/708"⟩, ⟨5388, "DU/1990/179"⟩, ⟨5389, "DU/1990/462"⟩, ⟨5390, "DU/2001/1353"⟩, ⟨5392, "DU/2013/1289"⟩, ⟨5394, "DU/2007/331"⟩, ⟨5396, "DU/2019/1572"⟩, ⟨5397, "DU/1996/491"⟩, ⟨5402, "DU/2010/530"⟩, ⟨5403, "DU/2017/648"⟩, ⟨5405, "DU/2002/676"⟩, ⟨5406, "DU/2006/708"⟩, ⟨5407, "DU/1990/179"⟩, ⟨5408, "DU/1990/462"⟩, ⟨5409, "DU/2001/1353"⟩, ⟨5410, "DU/1996/491"⟩, ⟨5411, "DU/2018/723"⟩, ⟨5424, "DU/2018/723"⟩, ⟨5425, "DU/2006/1119"⟩, ⟨5441, "DU/2000/1037"⟩, ⟨5484, "DU/2006/1119"⟩, ⟨5570, "DU/2025/1069"⟩, ⟨5573, "DU/2025/146"⟩, ⟨5577, "DU/2025/1408"⟩, ⟨5582, "DU/2025/935"⟩, ⟨5588, "DU/2025/1161"⟩, ⟨5592, "DU/2024/1863"⟩, ⟨5595, "DU/2025/820"⟩, ⟨5598, "DU/2025/1216"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5562, "DU/1997/933"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1546
