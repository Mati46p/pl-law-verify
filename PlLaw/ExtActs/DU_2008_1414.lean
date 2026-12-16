import PlLaw.Ext

/-! DU/2008/1414: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1414
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/254" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1992" => .uchylony
  | "DU/2007/125" => .obowiazujacy
  | "DU/2008/1414" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/707" => .uchylony
  | "DU/2021/1000" => .obowiazujacy
  | "DU/2021/1135" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/510" => .uchylony
  | "DU/2021/709" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/1135"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1414"⟩, ⟨1, "DU/2020/2320"⟩, ⟨1, "DU/2021/1135"⟩, ⟨50, "DU/2021/1000"⟩, ⟨50, "DU/2021/1641"⟩, ⟨50, "DU/2014/1741"⟩, ⟨50, "DU/2010/1427"⟩, ⟨67, "DU/2011/1092"⟩, ⟨71, "DU/2007/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/707"⟩, ⟨50, "DU/2021/709"⟩, ⟨50, "DU/2021/510"⟩, ⟨67, "DU/2020/224"⟩, ⟨71, "DU/2005/1992"⟩, ⟨71, "DU/1956/254"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1414
