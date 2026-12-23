import PlLaw.Ext

/-! DU/2006/1119: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1119
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | "DU/2026/1098" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/939"⟩, ⟨3, "DU/1997/938"⟩, ⟨3, "DU/1997/940"⟩, ⟨3, "DU/2000/1252"⟩, ⟨4, "DU/1997/934"⟩, ⟨4, "DU/2004/1207"⟩, ⟨4, "DU/2004/1205"⟩, ⟨4, "DU/2003/1153"⟩, ⟨4, "DU/2008/1507"⟩, ⟨4, "DU/2018/2215"⟩, ⟨5, "DU/2015/1844"⟩, ⟨5, "DU/2017/2486"⟩, ⟨5, "DU/2003/1153"⟩, ⟨6, "DU/2005/1538"⟩, ⟨6, "DU/2005/1539"⟩, ⟨6, "DU/2004/1546"⟩, ⟨6, "DU/2000/1099"⟩, ⟨6, "DU/2005/1537"⟩, ⟨7, "DU/2011/1175"⟩, ⟨11, "DU/2012/855"⟩, ⟨12, "DU/2017/819"⟩, ⟨16, "DU/2022/1488"⟩, ⟨17, "DU/2011/715"⟩, ⟨19, "DU/2025/146"⟩, ⟨22, "DU/2003/1153"⟩, ⟨22, "DU/2005/1537"⟩, ⟨46, "DU/1960/168"⟩, ⟨48, "DU/2005/1539"⟩, ⟨68, "DU/1994/591"⟩, ⟨85, "DU/2005/565"⟩, ⟨86, "DU/2018/646"⟩, ⟨99, "DU/1994/591"⟩, ⟨106, "DU/2016/996"⟩, ⟨106, "DU/2005/1538"⟩, ⟨123, "DU/2015/238"⟩, ⟨124, "DU/2005/1538"⟩, ⟨125, "DU/2005/1538"⟩, ⟨132, "DU/1994/591"⟩, ⟨144, "DU/1994/591"⟩, ⟨157, "DU/1994/591"⟩, ⟨169, "DU/1994/591"⟩, ⟨178, "DU/2023/1843"⟩, ⟨186, "DU/2005/565"⟩, ⟨187, "DU/2018/646"⟩, ⟨214, "DU/1994/591"⟩, ⟨233, "DU/2005/565"⟩, ⟨234, "DU/2018/1560"⟩, ⟨235, "DU/1993/34"⟩, ⟨268, "DU/2017/2486"⟩, ⟨281, "DU/2017/1089"⟩, ⟨287, "DU/1964/296"⟩, ⟨289, "DU/1997/934"⟩, ⟨289, "DU/2017/2486"⟩, ⟨289, "DU/2005/1538"⟩, ⟨289, "DU/2008/1507"⟩, ⟨289, "DU/2011/715"⟩, ⟨289, "DU/2017/819"⟩, ⟨289, "DU/2026/1098"⟩, ⟨293, "DU/1997/934"⟩, ⟨293, "DU/2017/2486"⟩, ⟨293, "DU/2005/1538"⟩, ⟨293, "DU/2011/1175"⟩, ⟨293, "DU/2017/819"⟩, ⟨336, "DU/1974/141"⟩, ⟨338, "DU/1994/591"⟩, ⟨340, "DU/2005/1414"⟩, ⟨366, "DU/1960/168"⟩, ⟨367, "DU/2018/646"⟩, ⟨368, "DU/1960/168"⟩, ⟨369, "DU/1960/168"⟩, ⟨370, "DU/1960/168"⟩, ⟨371, "DU/1960/168"⟩, ⟨374, "DU/1999/999"⟩, ⟨375, "DU/1960/168"⟩, ⟨377, "DU/1960/168"⟩, ⟨452, "DU/2015/1513"⟩, ⟨452, "DU/2016/996"⟩, ⟨481, "DU/2005/1538"⟩, ⟨500, "DU/2005/1537"⟩, ⟨508, "DU/2011/1175"⟩, ⟨511, "DU/2011/1175"⟩, ⟨512, "DU/2011/1175"⟩, ⟨513, "DU/2011/1175"⟩, ⟨514, "DU/2011/1175"⟩, ⟨517, "DU/2011/1175"⟩, ⟨520, "DU/2011/1175"⟩, ⟨523, "DU/2011/1175"⟩, ⟨556, "DU/1994/591"⟩, ⟨557, "DU/2005/1538"⟩, ⟨557, "DU/1994/591"⟩, ⟨560, "DU/2005/1538"⟩, ⟨561, "DU/2004/1205"⟩, ⟨561, "DU/2023/1843"⟩, ⟨564, "DU/1994/591"⟩, ⟨566, "DU/2005/1414"⟩, ⟨574, "DU/2005/1538"⟩, ⟨582, "DU/2005/1538"⟩, ⟨583, "DU/2005/1538"⟩, ⟨588, "DU/2005/1538"⟩, ⟨616, "DU/2015/1513"⟩, ⟨618, "DU/2017/1089"⟩, ⟨626, "DU/2002/676"⟩, ⟨628, "DU/2006/709"⟩, ⟨631, "DU/1997/741"⟩, ⟨632, "DU/1997/741"⟩, ⟨634, "DU/2016/2261"⟩, ⟨638, "DU/2005/565"⟩, ⟨651, "DU/2009/1070"⟩, ⟨668, "DU/1964/296"⟩, ⟨669, "DU/2016/1823"⟩, ⟨673, "DU/1960/168"⟩, ⟨704, "DU/1960/168"⟩, ⟨704, "DU/1997/553"⟩, ⟨706, "DU/1960/168"⟩, ⟨718, "DU/1966/151"⟩, ⟨721, "DU/1960/168"⟩, ⟨724, "DU/1997/926"⟩, ⟨787, "DU/1960/168"⟩, ⟨807, "DU/1960/168"⟩, ⟨828, "DU/2005/565"⟩, ⟨851, "DU/2024/1221"⟩, ⟨854, "DU/2018/1560"⟩, ⟨856, "DU/2018/1560"⟩, ⟨857, "DU/2018/1560"⟩, ⟨864, "DU/2018/1560"⟩, ⟨865, "DU/2018/1560"⟩, ⟨871, "DU/2005/1538"⟩, ⟨885, "DU/1960/168"⟩, ⟨905, "DU/1994/591"⟩, ⟨912, "DU/2018/1560"⟩, ⟨914, "DU/2018/646"⟩, ⟨936, "DU/2005/565"⟩, ⟨938, "DU/2005/565"⟩, ⟨942, "DU/2018/646"⟩, ⟨945, "DU/2017/1089"⟩, ⟨960, "DU/2005/1539"⟩, ⟨961, "DU/2005/1539"⟩, ⟨964, "DU/2005/1539"⟩, ⟨965, "DU/2005/1539"⟩, ⟨968, "DU/2005/1539"⟩, ⟨970, "DU/2005/1539"⟩, ⟨983, "DU/2005/1539"⟩, ⟨992, "DU/2005/1539"⟩, ⟨994, "DU/2005/1539"⟩, ⟨1045, "DU/1997/926"⟩, ⟨1046, "DU/1960/168"⟩, ⟨1048, "DU/2018/1560"⟩, ⟨1068, "DU/2015/1348"⟩, ⟨1069, "DU/1997/926"⟩, ⟨1072, "DU/2012/855"⟩, ⟨1075, "DU/1998/1118"⟩, ⟨1076, "DU/1981/101"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1153, "DU/1999/483"⟩, ⟨1154, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1119
