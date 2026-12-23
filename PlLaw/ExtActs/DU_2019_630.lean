import PlLaw.Ext

/-! DU/2019/630: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_630
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2007/343"⟩, ⟨7, "DU/2011/981"⟩, ⟨10, "DU/1997/348"⟩, ⟨10, "DU/2007/343"⟩, ⟨11, "DU/1994/591"⟩, ⟨13, "DU/2018/1089"⟩, ⟨14, "DU/1989/163"⟩, ⟨16, "DU/1997/741"⟩, ⟨17, "DU/1997/741"⟩, ⟨36, "DU/2008/1227"⟩, ⟨37, "DU/1997/741"⟩, ⟨47, "DU/1994/591"⟩, ⟨52, "DU/2005/1399"⟩, ⟨53, "DU/1991/131"⟩, ⟨54, "DU/1991/131"⟩, ⟨55, "DU/1991/131"⟩, ⟨57, "DU/1995/78"⟩, ⟨57, "DU/2017/1566"⟩, ⟨59, "DU/1991/444"⟩, ⟨61, "DU/2003/1568"⟩, ⟨62, "DU/1985/60"⟩, ⟨64, "DU/2002/1112"⟩, ⟨65, "DU/1997/44"⟩, ⟨66, "DU/2004/880"⟩, ⟨67, "DU/1989/163"⟩, ⟨68, "DU/2017/1566"⟩, ⟨69, "DU/2011/981"⟩, ⟨70, "DU/2011/981"⟩, ⟨72, "DU/1985/60"⟩, ⟨94, "DU/2003/717"⟩, ⟨107, "DU/1960/168"⟩, ⟨108, "DU/1960/168"⟩, ⟨109, "DU/1960/168"⟩, ⟨127, "DU/1991/131"⟩, ⟨128, "DU/2003/717"⟩, ⟨147, "DU/2008/1227"⟩, ⟨149, "DU/2003/717"⟩, ⟨150, "DU/2015/1777"⟩, ⟨162, "DU/2003/1568"⟩, ⟨163, "DU/2004/880"⟩, ⟨164, "DU/2004/880"⟩, ⟨166, "DU/2004/880"⟩, ⟨169, "DU/1994/414"⟩, ⟨185, "DU/2017/1566"⟩, ⟨188, "DU/2017/1566"⟩, ⟨189, "DU/2017/1566"⟩, ⟨194, "DU/2011/981"⟩, ⟨198, "DU/2008/1227"⟩, ⟨213, "DU/2008/1227"⟩, ⟨239, "DU/2008/1227"⟩, ⟨242, "DU/1997/741"⟩, ⟨244, "DU/2011/981"⟩, ⟨250, "DU/1997/348"⟩, ⟨252, "DU/2011/981"⟩, ⟨253, "DU/2011/981"⟩, ⟨263, "DU/2018/1089"⟩, ⟨264, "DU/2009/340"⟩, ⟨273, "DU/1997/741"⟩, ⟨275, "DU/1997/741"⟩, ⟨277, "DU/1997/44"⟩, ⟨296, "DU/1997/741"⟩, ⟨297, "DU/1997/741"⟩, ⟨299, "DU/1997/741"⟩, ⟨305, "DU/2017/1566"⟩, ⟨307, "DU/2017/1566"⟩, ⟨315, "DU/2017/1566"⟩, ⟨317, "DU/2017/1566"⟩, ⟨319, "DU/1991/444"⟩, ⟨323, "DU/1991/444"⟩, ⟨325, "DU/1997/741"⟩, ⟨331, "DU/1960/168"⟩, ⟨334, "DU/1960/168"⟩, ⟨351, "DU/2002/1270"⟩, ⟨354, "DU/2008/1227"⟩, ⟨355, "DU/2008/1227"⟩, ⟨358, "DU/1960/168"⟩, ⟨359, "DU/1960/168"⟩, ⟨360, "DU/1960/168"⟩, ⟨361, "DU/1960/168"⟩, ⟨364, "DU/2008/1227"⟩, ⟨368, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_630
