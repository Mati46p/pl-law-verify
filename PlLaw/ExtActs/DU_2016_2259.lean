import PlLaw.Ext

/-! DU/2016/2259: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2259
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/596" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2024/1823" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2000/1037"⟩, ⟨2, "DU/2005/551"⟩, ⟨10, "DU/1996/561"⟩, ⟨15, "DU/2002/1112"⟩, ⟨16, "DU/1997/348"⟩, ⟨17, "DU/2009/1540"⟩, ⟨18, "DU/1994/600"⟩, ⟨19, "DU/2003/789"⟩, ⟨20, "DU/2007/905"⟩, ⟨21, "DU/1994/398"⟩, ⟨22, "DU/1997/44"⟩, ⟨23, "DU/2007/136"⟩, ⟨29, "DU/1996/492"⟩, ⟨29, "DU/1997/348"⟩, ⟨34, "DU/2009/1240"⟩, ⟨45, "DU/2009/1240"⟩, ⟨54, "DU/2010/618"⟩, ⟨60, "DU/2018/1668"⟩, ⟨100, "DU/2017/1529"⟩, ⟨115, "DU/1964/93"⟩, ⟨134, "DU/1997/943"⟩, ⟨139, "DU/1996/561"⟩, ⟨147, "DU/2000/1037"⟩, ⟨148, "DU/2000/1037"⟩, ⟨161, "DU/2000/1037"⟩, ⟨175, "DU/1996/561"⟩, ⟨189, "DU/2005/1538"⟩, ⟨221, "DU/2021/1551"⟩, ⟨225, "DU/1996/561"⟩, ⟨243, "DU/2005/1538"⟩, ⟨254, "DU/1994/591"⟩, ⟨261, "DU/1994/591"⟩, ⟨263, "DU/1994/591"⟩, ⟨266, "DU/1994/591"⟩, ⟨269, "DU/1994/591"⟩, ⟨270, "DU/2005/1539"⟩, ⟨276, "DU/1994/591"⟩, ⟨277, "DU/1994/591"⟩, ⟨278, "DU/1994/591"⟩, ⟨281, "DU/2005/1539"⟩, ⟨282, "DU/2007/331"⟩, ⟨285, "DU/2007/331"⟩, ⟨286, "DU/2007/331"⟩, ⟨298, "DU/1996/561"⟩, ⟨302, "DU/2005/1538"⟩, ⟨330, "DU/1997/679"⟩, ⟨332, "DU/2007/331"⟩, ⟨333, "DU/2007/331"⟩, ⟨337, "DU/2016/1202"⟩, ⟨337, "DU/2010/404"⟩, ⟨337, "DU/2015/1272"⟩, ⟨351, "DU/2002/1679"⟩, ⟨372, "DU/2007/331"⟩, ⟨373, "DU/2007/331"⟩, ⟨379, "DU/2007/331"⟩, ⟨392, "DU/2007/331"⟩, ⟨428, "DU/2007/331"⟩, ⟨447, "DU/2007/331"⟩, ⟨487, "DU/1994/600"⟩, ⟨507, "DU/1995/792"⟩, ⟨509, "DU/2006/1658"⟩, ⟨511, "DU/2009/1240"⟩, ⟨512, "DU/2009/1240"⟩, ⟨518, "DU/2009/1240"⟩, ⟨522, "DU/2006/1658"⟩, ⟨530, "DU/1997/741"⟩, ⟨545, "DU/1997/741"⟩, ⟨546, "DU/1997/741"⟩, ⟨549, "DU/1964/93"⟩, ⟨562, "DU/1994/591"⟩, ⟨584, "DU/2005/1538"⟩, ⟨586, "DU/2015/1223"⟩, ⟨587, "DU/2009/1070"⟩, ⟨589, "DU/1997/24"⟩, ⟨590, "DU/2001/627"⟩, ⟨591, "DU/2017/1529"⟩, ⟨592, "DU/2017/1529"⟩, ⟨610, "DU/1997/741"⟩, ⟨620, "DU/1994/591"⟩, ⟨633, "DU/2001/1148"⟩, ⟨634, "DU/2016/2260"⟩, ⟨636, "DU/2024/1897"⟩, ⟨637, "DU/2024/1823"⟩, ⟨638, "DU/2026/160"⟩, ⟨642, "DU/2012/596"⟩, ⟨643, "DU/2016/2260"⟩, ⟨644, "DU/2016/2260"⟩, ⟨645, "DU/2024/834"⟩, ⟨651, "DU/2024/1940"⟩, ⟨653, "DU/2016/2260"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨297, "DU/1993/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2259
