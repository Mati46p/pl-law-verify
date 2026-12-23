import PlLaw.Ext

/-! DU/2009/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/2001/627"⟩, ⟨47, "DU/2001/627"⟩, ⟨52, "DU/2001/627"⟩, ⟨59, "DU/2001/627"⟩, ⟨60, "DU/2001/627"⟩, ⟨67, "DU/2001/627"⟩, ⟨68, "DU/2015/1223"⟩, ⟨76, "DU/2015/1223"⟩, ⟨77, "DU/2015/1223"⟩, ⟨80, "DU/2015/1223"⟩, ⟨81, "DU/2015/1223"⟩, ⟨82, "DU/2015/1223"⟩, ⟨93, "DU/2015/1223"⟩, ⟨99, "DU/2001/627"⟩, ⟨108, "DU/2015/1223"⟩, ⟨137, "DU/2020/2320"⟩, ⟨146, "DU/2001/627"⟩, ⟨161, "DU/2015/1223"⟩, ⟨167, "DU/2001/627"⟩, ⟨168, "DU/2001/627"⟩, ⟨198, "DU/2001/627"⟩, ⟨230, "DU/2006/1658"⟩, ⟨259, "DU/2001/627"⟩, ⟨262, "DU/2001/627"⟩, ⟨370, "DU/2001/627"⟩, ⟨377, "DU/2008/1227"⟩, ⟨446, "DU/2015/1223"⟩, ⟨451, "DU/2000/443"⟩, ⟨478, "DU/2006/1658"⟩, ⟨505, "DU/2015/1223"⟩, ⟨537, "DU/2015/1223"⟩, ⟨537, "DU/2001/627"⟩, ⟨631, "DU/2001/627"⟩, ⟨639, "DU/2001/627"⟩, ⟨732, "DU/2008/1227"⟩, ⟨736, "DU/2016/542"⟩, ⟨858, "DU/2016/1947"⟩, ⟨862, "DU/2004/622"⟩, ⟨869, "DU/1997/553"⟩, ⟨871, "DU/2004/622"⟩, ⟨881, "DU/1997/926"⟩, ⟨882, "DU/2018/646"⟩, ⟨888, "DU/2002/1270"⟩, ⟨923, "DU/1997/926"⟩, ⟨935, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1070
