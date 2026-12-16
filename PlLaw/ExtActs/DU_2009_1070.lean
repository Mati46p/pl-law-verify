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
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2025/1863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2001/627"⟩, ⟨40, "DU/2001/627"⟩, ⟨45, "DU/2001/627"⟩, ⟨48, "DU/2001/627"⟩, ⟨49, "DU/2001/627"⟩, ⟨55, "DU/2001/627"⟩, ⟨56, "DU/2015/1223"⟩, ⟨64, "DU/2015/1223"⟩, ⟨65, "DU/2015/1223"⟩, ⟨68, "DU/2015/1223"⟩, ⟨69, "DU/2015/1223"⟩, ⟨70, "DU/2015/1223"⟩, ⟨81, "DU/2015/1223"⟩, ⟨85, "DU/2001/627"⟩, ⟨93, "DU/2015/1223"⟩, ⟨121, "DU/2020/2320"⟩, ⟨130, "DU/2001/627"⟩, ⟨145, "DU/2015/1223"⟩, ⟨152, "DU/2001/627"⟩, ⟨153, "DU/2001/627"⟩, ⟨183, "DU/2001/627"⟩, ⟨213, "DU/2006/1658"⟩, ⟨235, "DU/2001/627"⟩, ⟨238, "DU/2001/627"⟩, ⟨346, "DU/2001/627"⟩, ⟨351, "DU/2008/1227"⟩, ⟨410, "DU/2015/1223"⟩, ⟨415, "DU/2000/443"⟩, ⟨442, "DU/2006/1658"⟩, ⟨469, "DU/2015/1223"⟩, ⟨501, "DU/2015/1223"⟩, ⟨501, "DU/2001/627"⟩, ⟨594, "DU/2001/627"⟩, ⟨602, "DU/2001/627"⟩, ⟨695, "DU/2008/1227"⟩, ⟨699, "DU/2016/542"⟩, ⟨823, "DU/2016/1947"⟩, ⟨827, "DU/2004/622"⟩, ⟨834, "DU/1997/553"⟩, ⟨835, "DU/1997/553"⟩, ⟨836, "DU/2004/622"⟩, ⟨846, "DU/1997/926"⟩, ⟨847, "DU/2018/646"⟩, ⟨853, "DU/2002/1270"⟩, ⟨888, "DU/1997/926"⟩, ⟨900, "DU/2009/1240"⟩, ⟨906, "DU/2009/1070"⟩, ⟨972, "DU/2025/1863"⟩, ⟨977, "DU/2024/1940"⟩, ⟨980, "DU/2024/834"⟩, ⟨1013, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1070
