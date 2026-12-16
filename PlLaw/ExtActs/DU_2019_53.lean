import PlLaw.Ext

/-! DU/2019/53: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_53
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2025/1881" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/2015/1569"⟩, ⟨39, "DU/2014/1741"⟩, ⟨40, "DU/2013/1650"⟩, ⟨41, "DU/2013/1650"⟩, ⟨42, "DU/2006/1043"⟩, ⟨43, "DU/2006/1043"⟩, ⟨44, "DU/2003/1176"⟩, ⟨52, "DU/2022/655"⟩, ⟨53, "DU/2022/655"⟩, ⟨55, "DU/2022/655"⟩, ⟨56, "DU/2022/350"⟩, ⟨63, "DU/1997/602"⟩, ⟨65, "DU/1997/602"⟩, ⟨66, "DU/2018/1480"⟩, ⟨67, "DU/2011/1367"⟩, ⟨68, "DU/2018/1137"⟩, ⟨152, "DU/2002/676"⟩, ⟨153, "DU/2006/709"⟩, ⟨154, "DU/2002/676"⟩, ⟨160, "DU/2018/646"⟩, ⟨161, "DU/2018/646"⟩, ⟨217, "DU/2002/676"⟩, ⟨218, "DU/2006/709"⟩, ⟨219, "DU/2002/676"⟩, ⟨258, "DU/2010/1228"⟩, ⟨286, "DU/2010/1228"⟩, ⟨315, "DU/1997/602"⟩, ⟨315, "DU/2003/1176"⟩, ⟨315, "DU/1999/549"⟩, ⟨315, "DU/2015/1569"⟩, ⟨317, "DU/1997/602"⟩, ⟨318, "DU/1997/602"⟩, ⟨319, "DU/2003/1176"⟩, ⟨320, "DU/1999/549"⟩, ⟨321, "DU/2015/1569"⟩, ⟨321, "DU/1997/602"⟩, ⟨342, "DU/2025/1881"⟩, ⟨342, "DU/2024/1863"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨323, "DU/2003/1750"⟩, ⟨323, "DU/1967/220"⟩, ⟨325, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_53
