import PlLaw.Ext

/-! DU/2023/1113: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1113
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2024/1847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1989/163"⟩, ⟨4, "DU/2016/2259"⟩, ⟨4, "DU/2007/331"⟩, ⟨5, "DU/1994/414"⟩, ⟨6, "DU/1994/414"⟩, ⟨7, "DU/1997/741"⟩, ⟨11, "DU/1960/168"⟩, ⟨27, "DU/2008/1227"⟩, ⟨28, "DU/1997/741"⟩, ⟨37, "DU/1985/60"⟩, ⟨43, "DU/2004/880"⟩, ⟨45, "DU/2005/1399"⟩, ⟨46, "DU/1989/163"⟩, ⟨51, "DU/1991/444"⟩, ⟨53, "DU/2004/880"⟩, ⟨54, "DU/2008/1227"⟩, ⟨55, "DU/2004/880"⟩, ⟨58, "DU/2003/1568"⟩, ⟨59, "DU/2017/1566"⟩, ⟨60, "DU/2011/981"⟩, ⟨62, "DU/2002/1112"⟩, ⟨63, "DU/2018/1089"⟩, ⟨68, "DU/1985/60"⟩, ⟨70, "DU/2003/1568"⟩, ⟨78, "DU/1960/168"⟩, ⟨104, "DU/2004/880"⟩, ⟨115, "DU/1985/60"⟩, ⟨121, "DU/2003/717"⟩, ⟨127, "DU/2008/1227"⟩, ⟨128, "DU/2003/717"⟩, ⟨147, "DU/2004/880"⟩, ⟨149, "DU/1995/78"⟩, ⟨150, "DU/1995/78"⟩, ⟨152, "DU/1994/414"⟩, ⟨154, "DU/1960/168"⟩, ⟨155, "DU/1994/414"⟩, ⟨159, "DU/1994/414"⟩, ⟨161, "DU/1960/168"⟩, ⟨164, "DU/2017/1566"⟩, ⟨166, "DU/2017/1566"⟩, ⟨167, "DU/2017/1566"⟩, ⟨174, "DU/2008/1227"⟩, ⟨178, "DU/1960/168"⟩, ⟨187, "DU/2008/1227"⟩, ⟨198, "DU/2004/880"⟩, ⟨204, "DU/2008/1227"⟩, ⟨207, "DU/1997/741"⟩, ⟨209, "DU/1994/414"⟩, ⟨211, "DU/1960/168"⟩, ⟨223, "DU/1997/741"⟩, ⟨225, "DU/1997/741"⟩, ⟨229, "DU/2018/1089"⟩, ⟨231, "DU/2018/1089"⟩, ⟨234, "DU/1997/741"⟩, ⟨245, "DU/1997/741"⟩, ⟨253, "DU/1997/741"⟩, ⟨254, "DU/1997/741"⟩, ⟨256, "DU/1997/741"⟩, ⟨258, "DU/1997/741"⟩, ⟨260, "DU/2017/1566"⟩, ⟨261, "DU/2017/1566"⟩, ⟨268, "DU/2017/1566"⟩, ⟨271, "DU/1991/444"⟩, ⟨272, "DU/1960/168"⟩, ⟨275, "DU/1991/444"⟩, ⟨278, "DU/1991/444"⟩, ⟨279, "DU/1960/168"⟩, ⟨285, "DU/1960/168"⟩, ⟨286, "DU/1960/168"⟩, ⟨288, "DU/1960/168"⟩, ⟨289, "DU/1960/168"⟩, ⟨291, "DU/1960/168"⟩, ⟨297, "DU/2002/1270"⟩, ⟨300, "DU/2008/1227"⟩, ⟨301, "DU/2008/1227"⟩, ⟨304, "DU/1960/168"⟩, ⟨305, "DU/1960/168"⟩, ⟨306, "DU/1960/168"⟩, ⟨307, "DU/1960/168"⟩, ⟨311, "DU/2008/1227"⟩, ⟨314, "DU/1960/168"⟩, ⟨323, "DU/1997/348"⟩, ⟨325, "DU/2015/478"⟩, ⟨328, "DU/1994/414"⟩, ⟨331, "DU/2018/2538"⟩, ⟨331, "DU/2007/905"⟩, ⟨332, "DU/2018/2538"⟩, ⟨335, "DU/2024/1847"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1113
