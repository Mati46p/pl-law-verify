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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/2015/1569"⟩, ⟨40, "DU/2014/1741"⟩, ⟨41, "DU/2013/1650"⟩, ⟨42, "DU/2013/1650"⟩, ⟨43, "DU/2006/1043"⟩, ⟨44, "DU/2006/1043"⟩, ⟨45, "DU/2003/1176"⟩, ⟨53, "DU/2022/655"⟩, ⟨54, "DU/2022/655"⟩, ⟨56, "DU/2022/655"⟩, ⟨57, "DU/2022/350"⟩, ⟨64, "DU/1997/602"⟩, ⟨66, "DU/1997/602"⟩, ⟨67, "DU/2018/1480"⟩, ⟨68, "DU/2011/1367"⟩, ⟨69, "DU/2018/1137"⟩, ⟨155, "DU/2002/676"⟩, ⟨156, "DU/2006/709"⟩, ⟨157, "DU/2002/676"⟩, ⟨163, "DU/2018/646"⟩, ⟨164, "DU/2018/646"⟩, ⟨220, "DU/2002/676"⟩, ⟨221, "DU/2006/709"⟩, ⟨222, "DU/2002/676"⟩, ⟨261, "DU/2010/1228"⟩, ⟨290, "DU/2010/1228"⟩, ⟨332, "DU/1997/602"⟩, ⟨332, "DU/2003/1176"⟩, ⟨332, "DU/1999/549"⟩, ⟨332, "DU/2015/1569"⟩, ⟨334, "DU/1997/602"⟩, ⟨335, "DU/1997/602"⟩, ⟨336, "DU/2003/1176"⟩, ⟨337, "DU/1999/549"⟩, ⟨338, "DU/2015/1569"⟩, ⟨339, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨342, "DU/2003/1750"⟩, ⟨342, "DU/1967/220"⟩, ⟨344, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_53
