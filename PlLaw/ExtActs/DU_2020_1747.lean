import PlLaw.Ext

/-! DU/2020/1747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2014/301" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1180" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/627"⟩, ⟨4, "DU/1997/44"⟩, ⟨5, "DU/1997/484"⟩, ⟨9, "DU/2000/948"⟩, ⟨12, "DU/2004/535"⟩, ⟨15, "DU/2006/61"⟩, ⟨18, "DU/2005/2251"⟩, ⟨19, "DU/2009/11"⟩, ⟨29, "DU/2011/235"⟩, ⟨33, "DU/2018/398"⟩, ⟨34, "DU/2018/2161"⟩, ⟨38, "DU/2019/55"⟩, ⟨41, "DU/2019/1123"⟩, ⟨51, "DU/2019/1180"⟩, ⟨52, "DU/2019/1924"⟩, ⟨53, "DU/2019/1820"⟩, ⟨54, "DU/2020/374"⟩, ⟨76, "DU/2020/568"⟩, ⟨82, "DU/2020/567"⟩, ⟨85, "DU/1991/400"⟩, ⟨86, "DU/1998/887"⟩, ⟨87, "DU/1990/462"⟩, ⟨88, "DU/1990/462"⟩, ⟨91, "DU/1991/400"⟩, ⟨93, "DU/2009/1240"⟩, ⟨94, "DU/2009/1240"⟩, ⟨95, "DU/2009/1240"⟩, ⟨97, "DU/2020/374"⟩, ⟨98, "DU/2020/374"⟩, ⟨104, "DU/2009/1240"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/1994/627"⟩, ⟨110, "DU/1994/627"⟩, ⟨112, "DU/2020/374"⟩, ⟨114, "DU/2020/374"⟩, ⟨119, "DU/2014/301"⟩, ⟨120, "DU/2014/301"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1747
