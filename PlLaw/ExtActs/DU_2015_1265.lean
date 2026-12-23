import PlLaw.Ext

/-! DU/2015/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/348"⟩, ⟨3, "DU/2018/1089"⟩, ⟨5, "DU/1994/414"⟩, ⟨5, "DU/1997/348"⟩, ⟨6, "DU/2018/317"⟩, ⟨7, "DU/1989/163"⟩, ⟨8, "DU/1997/348"⟩, ⟨9, "DU/1997/348"⟩, ⟨10, "DU/1994/414"⟩, ⟨11, "DU/1994/414"⟩, ⟨12, "DU/1997/741"⟩, ⟨16, "DU/1997/348"⟩, ⟨17, "DU/2018/317"⟩, ⟨19, "DU/1997/741"⟩, ⟨20, "DU/2021/234"⟩, ⟨22, "DU/1997/348"⟩, ⟨24, "DU/1994/414"⟩, ⟨25, "DU/1994/414"⟩, ⟨26, "DU/2008/1227"⟩, ⟨27, "DU/1994/414"⟩, ⟨29, "DU/2018/9"⟩, ⟨29, "DU/2000/1037"⟩, ⟨36, "DU/1991/131"⟩, ⟨43, "DU/2008/1227"⟩, ⟨45, "DU/1997/741"⟩, ⟨60, "DU/2005/1399"⟩, ⟨61, "DU/1991/131"⟩, ⟨62, "DU/1991/131"⟩, ⟨62, "DU/2021/234"⟩, ⟨63, "DU/1991/131"⟩, ⟨64, "DU/1989/163"⟩, ⟨65, "DU/1991/131"⟩, ⟨67, "DU/1991/444"⟩, ⟨69, "DU/2003/1568"⟩, ⟨70, "DU/2003/789"⟩, ⟨72, "DU/2002/1112"⟩, ⟨73, "DU/2004/880"⟩, ⟨74, "DU/2011/981"⟩, ⟨75, "DU/2011/981"⟩, ⟨76, "DU/2017/1566"⟩, ⟨77, "DU/1995/78"⟩, ⟨77, "DU/2017/1566"⟩, ⟨78, "DU/1985/60"⟩, ⟨79, "DU/1997/44"⟩, ⟨80, "DU/2021/234"⟩, ⟨81, "DU/1991/131"⟩, ⟨84, "DU/1985/60"⟩, ⟨112, "DU/2003/717"⟩, ⟨144, "DU/1991/131"⟩, ⟨145, "DU/2003/717"⟩, ⟨152, "DU/1960/168"⟩, ⟨153, "DU/1960/168"⟩, ⟨154, "DU/1960/168"⟩, ⟨170, "DU/2008/1227"⟩, ⟨172, "DU/2003/717"⟩, ⟨172, "DU/2015/1777"⟩, ⟨184, "DU/2003/1568"⟩, ⟨185, "DU/2004/880"⟩, ⟨186, "DU/2004/880"⟩, ⟨189, "DU/1994/414"⟩, ⟨194, "DU/1994/414"⟩, ⟨195, "DU/1994/414"⟩, ⟨199, "DU/1994/414"⟩, ⟨204, "DU/2017/1566"⟩, ⟨207, "DU/2017/1566"⟩, ⟨208, "DU/2017/1566"⟩, ⟨216, "DU/2008/1227"⟩, ⟨227, "DU/2011/981"⟩, ⟨230, "DU/1994/414"⟩, ⟨234, "DU/2008/1227"⟩, ⟨259, "DU/2008/1227"⟩, ⟨262, "DU/1997/741"⟩, ⟨263, "DU/1997/348"⟩, ⟨267, "DU/1991/444"⟩, ⟨277, "DU/2018/1089"⟩, ⟨278, "DU/2009/340"⟩, ⟨284, "DU/1994/414"⟩, ⟨303, "DU/1997/741"⟩, ⟨312, "DU/1997/741"⟩, ⟨319, "DU/2017/1566"⟩, ⟨321, "DU/2017/1566"⟩, ⟨329, "DU/2017/1566"⟩, ⟨331, "DU/2017/1566"⟩, ⟨336, "DU/1997/741"⟩, ⟨339, "DU/1997/741"⟩, ⟨341, "DU/1960/168"⟩, ⟨342, "DU/1997/44"⟩, ⟨345, "DU/1997/741"⟩, ⟨350, "DU/1960/168"⟩, ⟨354, "DU/1960/168"⟩, ⟨367, "DU/2002/1270"⟩, ⟨372, "DU/2008/1227"⟩, ⟨373, "DU/2008/1227"⟩, ⟨374, "DU/2008/1227"⟩, ⟨377, "DU/1960/168"⟩, ⟨378, "DU/1960/168"⟩, ⟨379, "DU/1960/168"⟩, ⟨380, "DU/1960/168"⟩, ⟨383, "DU/2008/1227"⟩, ⟨389, "DU/1960/168"⟩, ⟨405, "DU/1997/348"⟩, ⟨406, "DU/1997/348"⟩, ⟨408, "DU/2003/717"⟩, ⟨410, "DU/2003/717"⟩, ⟨411, "DU/1960/168"⟩, ⟨412, "DU/1960/168"⟩, ⟨413, "DU/1997/741"⟩, ⟨414, "DU/1960/168"⟩, ⟨415, "DU/1960/168"⟩, ⟨416, "DU/1960/168"⟩, ⟨423, "DU/1997/741"⟩, ⟨424, "DU/1997/741"⟩, ⟨425, "DU/1997/741"⟩, ⟨427, "DU/1997/741"⟩, ⟨431, "DU/1997/741"⟩, ⟨433, "DU/1985/60"⟩, ⟨435, "DU/1994/414"⟩, ⟨439, "DU/1985/60"⟩, ⟨440, "DU/2009/1240"⟩, ⟨440, "DU/1985/60"⟩, ⟨441, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1265
