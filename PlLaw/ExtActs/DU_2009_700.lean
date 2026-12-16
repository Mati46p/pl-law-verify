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
  | "DU/2024/1881" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1989/163"⟩, ⟨5, "DU/2019/2019"⟩, ⟨7, "DU/1997/741"⟩, ⟨33, "DU/1997/741"⟩, ⟨52, "DU/2008/1227"⟩, ⟨66, "DU/2005/1399"⟩, ⟨67, "DU/1991/131"⟩, ⟨69, "DU/1991/131"⟩, ⟨70, "DU/1991/131"⟩, ⟨72, "DU/2017/1566"⟩, ⟨74, "DU/1991/444"⟩, ⟨76, "DU/2003/1568"⟩, ⟨77, "DU/1985/60"⟩, ⟨78, "DU/2003/789"⟩, ⟨80, "DU/2002/1112"⟩, ⟨81, "DU/1997/44"⟩, ⟨82, "DU/2004/880"⟩, ⟨83, "DU/1989/163"⟩, ⟨84, "DU/2017/1566"⟩, ⟨85, "DU/2011/981"⟩, ⟨86, "DU/2011/981"⟩, ⟨107, "DU/2003/717"⟩, ⟨123, "DU/1960/168"⟩, ⟨141, "DU/1991/131"⟩, ⟨143, "DU/2003/717"⟩, ⟨164, "DU/2003/717"⟩, ⟨165, "DU/2015/1777"⟩, ⟨178, "DU/2003/1568"⟩, ⟨179, "DU/2004/880"⟩, ⟨180, "DU/2004/880"⟩, ⟨183, "DU/1994/414"⟩, ⟨188, "DU/1994/414"⟩, ⟨189, "DU/1994/414"⟩, ⟨194, "DU/2004/880"⟩, ⟨197, "DU/2004/880"⟩, ⟨199, "DU/2004/880"⟩, ⟨201, "DU/1994/414"⟩, ⟨206, "DU/2017/1566"⟩, ⟨209, "DU/2017/1566"⟩, ⟨210, "DU/2017/1566"⟩, ⟨218, "DU/2008/1227"⟩, ⟨233, "DU/2008/1227"⟩, ⟨258, "DU/2008/1227"⟩, ⟨261, "DU/1997/741"⟩, ⟨262, "DU/1997/348"⟩, ⟨264, "DU/2011/981"⟩, ⟨267, "DU/1994/414"⟩, ⟨276, "DU/2018/1089"⟩, ⟨277, "DU/2009/340"⟩, ⟨288, "DU/1997/741"⟩, ⟨290, "DU/1997/741"⟩, ⟨292, "DU/1997/741"⟩, ⟨293, "DU/1997/44"⟩, ⟨312, "DU/1997/741"⟩, ⟨313, "DU/1997/741"⟩, ⟨315, "DU/1997/741"⟩, ⟨323, "DU/2017/1566"⟩, ⟨325, "DU/2017/1566"⟩, ⟨333, "DU/2017/1566"⟩, ⟨335, "DU/2017/1566"⟩, ⟨338, "DU/1991/444"⟩, ⟨339, "DU/1991/444"⟩, ⟨343, "DU/1991/444"⟩, ⟨346, "DU/1997/741"⟩, ⟨355, "DU/1997/484"⟩, ⟨356, "DU/1997/348"⟩, ⟨363, "DU/1960/168"⟩, ⟨365, "DU/1960/168"⟩, ⟨374, "DU/2002/1270"⟩, ⟨377, "DU/2008/1227"⟩, ⟨378, "DU/2008/1227"⟩, ⟨381, "DU/1960/168"⟩, ⟨382, "DU/1960/168"⟩, ⟨383, "DU/1960/168"⟩, ⟨384, "DU/1960/168"⟩, ⟨387, "DU/2008/1227"⟩, ⟨391, "DU/1960/168"⟩, ⟨469, "DU/1997/348"⟩, ⟨471, "DU/1997/348"⟩, ⟨481, "DU/2011/981"⟩, ⟨489, "DU/1994/398"⟩, ⟨524, "DU/2024/1881"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_700
