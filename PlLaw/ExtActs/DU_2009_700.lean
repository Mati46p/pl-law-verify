import PlLaw.Ext

/-! DU/2009/700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1989/163"⟩, ⟨6, "DU/2019/2019"⟩, ⟨8, "DU/1997/741"⟩, ⟨35, "DU/1997/741"⟩, ⟨54, "DU/2008/1227"⟩, ⟨56, "DU/1997/741"⟩, ⟨68, "DU/2005/1399"⟩, ⟨69, "DU/1991/131"⟩, ⟨70, "DU/1991/131"⟩, ⟨71, "DU/1991/131"⟩, ⟨72, "DU/1991/131"⟩, ⟨74, "DU/1995/78"⟩, ⟨74, "DU/2017/1566"⟩, ⟨76, "DU/1991/444"⟩, ⟨78, "DU/2003/1568"⟩, ⟨79, "DU/1985/60"⟩, ⟨80, "DU/2003/789"⟩, ⟨82, "DU/2002/1112"⟩, ⟨83, "DU/1997/44"⟩, ⟨84, "DU/2004/880"⟩, ⟨85, "DU/1989/163"⟩, ⟨86, "DU/2017/1566"⟩, ⟨87, "DU/2011/981"⟩, ⟨88, "DU/2011/981"⟩, ⟨109, "DU/2003/717"⟩, ⟨124, "DU/1960/168"⟩, ⟨142, "DU/1991/131"⟩, ⟨144, "DU/2003/717"⟩, ⟨163, "DU/2008/1227"⟩, ⟨165, "DU/2003/717"⟩, ⟨166, "DU/2015/1777"⟩, ⟨179, "DU/2003/1568"⟩, ⟨180, "DU/2004/880"⟩, ⟨181, "DU/2004/880"⟩, ⟨184, "DU/1994/414"⟩, ⟨189, "DU/1994/414"⟩, ⟨190, "DU/1994/414"⟩, ⟨195, "DU/2004/880"⟩, ⟨198, "DU/2004/880"⟩, ⟨200, "DU/2004/880"⟩, ⟨202, "DU/1994/414"⟩, ⟨207, "DU/2017/1566"⟩, ⟨210, "DU/2017/1566"⟩, ⟨211, "DU/2017/1566"⟩, ⟨219, "DU/2008/1227"⟩, ⟨234, "DU/2008/1227"⟩, ⟨259, "DU/2008/1227"⟩, ⟨262, "DU/1997/741"⟩, ⟨263, "DU/1997/348"⟩, ⟨265, "DU/2011/981"⟩, ⟨268, "DU/1994/414"⟩, ⟨277, "DU/2018/1089"⟩, ⟨278, "DU/2009/340"⟩, ⟨289, "DU/1997/741"⟩, ⟨291, "DU/1997/741"⟩, ⟨293, "DU/1997/741"⟩, ⟨294, "DU/1997/44"⟩, ⟨313, "DU/1997/741"⟩, ⟨314, "DU/1997/741"⟩, ⟨316, "DU/1997/741"⟩, ⟨324, "DU/2017/1566"⟩, ⟨326, "DU/2017/1566"⟩, ⟨334, "DU/2017/1566"⟩, ⟨336, "DU/2017/1566"⟩, ⟨339, "DU/1991/444"⟩, ⟨340, "DU/1991/444"⟩, ⟨344, "DU/1991/444"⟩, ⟨347, "DU/1997/741"⟩, ⟨356, "DU/1997/484"⟩, ⟨357, "DU/1997/348"⟩, ⟨364, "DU/1960/168"⟩, ⟨366, "DU/1960/168"⟩, ⟨375, "DU/2002/1270"⟩, ⟨378, "DU/2008/1227"⟩, ⟨379, "DU/2008/1227"⟩, ⟨382, "DU/1960/168"⟩, ⟨383, "DU/1960/168"⟩, ⟨384, "DU/1960/168"⟩, ⟨385, "DU/1960/168"⟩, ⟨388, "DU/2008/1227"⟩, ⟨392, "DU/1960/168"⟩, ⟨481, "DU/1997/348"⟩, ⟨483, "DU/1997/348"⟩, ⟨494, "DU/2011/981"⟩, ⟨502, "DU/1994/398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_700
