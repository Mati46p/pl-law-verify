import PlLaw.Ext

/-! DU/1994/627: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_627
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2025/1014" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2007/136"⟩, ⟨15, "DU/2016/1920"⟩, ⟨15, "DU/2019/2019"⟩, ⟨16, "DU/2009/100"⟩, ⟨28, "DU/2007/136"⟩, ⟨134, "DU/2007/136"⟩, ⟨140, "DU/1985/60"⟩, ⟨143, "DU/1985/60"⟩, ⟨151, "DU/1997/602"⟩, ⟨155, "DU/1985/60"⟩, ⟨170, "DU/2006/1199"⟩, ⟨178, "DU/2006/61"⟩, ⟨178, "DU/2019/1123"⟩, ⟨182, "DU/2006/61"⟩, ⟨183, "DU/2006/61"⟩, ⟨195, "DU/2009/11"⟩, ⟨228, "DU/2009/11"⟩, ⟨229, "DU/2009/11"⟩, ⟨230, "DU/2009/11"⟩, ⟨235, "DU/2009/11"⟩, ⟨236, "DU/2009/11"⟩, ⟨239, "DU/2009/11"⟩, ⟨245, "DU/2009/11"⟩, ⟨246, "DU/1997/926"⟩, ⟨249, "DU/2004/622"⟩, ⟨250, "DU/1997/926"⟩, ⟨260, "DU/1997/484"⟩, ⟨264, "DU/1985/60"⟩, ⟨274, "DU/2007/136"⟩, ⟨277, "DU/1985/60"⟩, ⟨278, "DU/1985/60"⟩, ⟨279, "DU/1985/60"⟩, ⟨280, "DU/1985/60"⟩, ⟨281, "DU/1985/60"⟩, ⟨288, "DU/2019/2019"⟩, ⟨289, "DU/2019/2019"⟩, ⟨293, "DU/2004/1546"⟩, ⟨294, "DU/1985/60"⟩, ⟨297, "DU/1985/60"⟩, ⟨299, "DU/1971/114"⟩, ⟨304, "DU/1985/60"⟩, ⟨308, "DU/2009/1240"⟩, ⟨310, "DU/1997/484"⟩, ⟨312, "DU/1997/484"⟩, ⟨330, "DU/1985/60"⟩, ⟨332, "DU/1985/60"⟩, ⟨333, "DU/1985/60"⟩, ⟨334, "DU/1985/60"⟩, ⟨335, "DU/1985/60"⟩, ⟨342, "DU/1985/60"⟩, ⟨351, "DU/2009/1240"⟩, ⟨352, "DU/1985/60"⟩, ⟨360, "DU/2007/136"⟩, ⟨363, "DU/1997/484"⟩, ⟨374, "DU/1985/60"⟩, ⟨375, "DU/1985/60"⟩, ⟨387, "DU/1985/60"⟩, ⟨390, "DU/1985/60"⟩, ⟨399, "DU/2009/1240"⟩, ⟨399, "DU/2006/1658"⟩, ⟨406, "DU/2009/1240"⟩, ⟨456, "DU/1997/939"⟩, ⟨463, "DU/2005/1538"⟩, ⟨465, "DU/2015/238"⟩, ⟨466, "DU/1997/484"⟩, ⟨512, "DU/1994/627"⟩, ⟨519, "DU/2023/1688"⟩, ⟨520, "DU/2025/1014"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨281, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_627
