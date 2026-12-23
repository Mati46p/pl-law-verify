import PlLaw.Ext

/-! DU/2007/343: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_343
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨35, "DU/2006/1199"⟩, ⟨60, "DU/2009/11"⟩, ⟨67, "DU/1997/348"⟩, ⟨68, "DU/1997/348"⟩, ⟨98, "DU/2011/981"⟩, ⟨149, "DU/1994/591"⟩, ⟨150, "DU/1994/591"⟩, ⟨207, "DU/1994/591"⟩, ⟨209, "DU/1994/591"⟩, ⟨342, "DU/1997/348"⟩, ⟨343, "DU/1997/348"⟩, ⟨392, "DU/1997/348"⟩, ⟨393, "DU/1997/348"⟩, ⟨421, "DU/1960/168"⟩, ⟨476, "DU/1997/926"⟩, ⟨477, "DU/1997/926"⟩, ⟨526, "DU/1997/348"⟩, ⟨535, "DU/1997/348"⟩, ⟨558, "DU/2009/700"⟩, ⟨613, "DU/1997/348"⟩, ⟨615, "DU/1997/348"⟩, ⟨637, "DU/1997/348"⟩, ⟨640, "DU/2009/1240"⟩, ⟨666, "DU/1997/348"⟩, ⟨669, "DU/1997/348"⟩, ⟨672, "DU/2009/1240"⟩, ⟨726, "DU/2018/646"⟩, ⟨828, "DU/2004/535"⟩, ⟨828, "DU/2006/1200"⟩, ⟨830, "DU/2006/1200"⟩, ⟨834, "DU/2006/1200"⟩, ⟨838, "DU/2006/1200"⟩, ⟨848, "DU/2006/1200"⟩, ⟨857, "DU/1997/348"⟩, ⟨871, "DU/1997/602"⟩, ⟨897, "DU/2010/1228"⟩, ⟨917, "DU/2021/255"⟩, ⟨1014, "DU/1997/348"⟩, ⟨1104, "DU/2006/1200"⟩, ⟨1105, "DU/2006/1200"⟩, ⟨1165, "DU/1997/926"⟩, ⟨1178, "DU/1997/926"⟩, ⟨1208, "DU/2020/568"⟩, ⟨1209, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1212, "DU/1996/404"⟩, ⟨1230, "DU/1996/404"⟩, ⟨1232, "DU/1996/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_343
