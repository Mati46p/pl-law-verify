import PlLaw.Ext

/-! DU/2010/530: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_530
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2020/2320"⟩, ⟨16, "DU/2018/649"⟩, ⟨31, "DU/2018/649"⟩, ⟨33, "DU/2018/649"⟩, ⟨60, "DU/1964/93"⟩, ⟨60, "DU/2011/887"⟩, ⟨61, "DU/2007/1378"⟩, ⟨61, "DU/1997/557"⟩, ⟨62, "DU/2011/715"⟩, ⟨64, "DU/1997/939"⟩, ⟨92, "DU/1997/939"⟩, ⟨121, "DU/1960/168"⟩, ⟨133, "DU/2007/1378"⟩, ⟨134, "DU/1997/939"⟩, ⟨137, "DU/1964/296"⟩, ⟨204, "DU/2007/1378"⟩, ⟨205, "DU/2007/1378"⟩, ⟨206, "DU/2011/887"⟩, ⟨295, "DU/2002/1679"⟩, ⟨306, "DU/1997/939"⟩, ⟨310, "DU/2002/676"⟩, ⟨310, "DU/2006/709"⟩, ⟨310, "DU/1990/179"⟩, ⟨311, "DU/2018/138"⟩, ⟨312, "DU/2018/729"⟩, ⟨313, "DU/2016/1947"⟩, ⟨317, "DU/2006/1119"⟩, ⟨318, "DU/1995/59"⟩, ⟨319, "DU/2006/708"⟩, ⟨319, "DU/1990/462"⟩, ⟨323, "DU/1966/151"⟩, ⟨325, "DU/1966/151"⟩, ⟨325, "DU/1996/491"⟩, ⟨325, "DU/2001/1353"⟩, ⟨339, "DU/2002/1679"⟩, ⟨342, "DU/2010/1427"⟩, ⟨343, "DU/1995/439"⟩, ⟨344, "DU/2018/647"⟩, ⟨345, "DU/1997/769"⟩, ⟨346, "DU/2019/55"⟩, ⟨347, "DU/1966/151"⟩, ⟨348, "DU/2010/1427"⟩, ⟨402, "DU/2007/1378"⟩, ⟨476, "DU/2018/646"⟩, ⟨478, "DU/1964/93"⟩, ⟨479, "DU/1964/93"⟩, ⟨481, "DU/1964/93"⟩, ⟨482, "DU/1964/93"⟩, ⟨498, "DU/2001/1148"⟩, ⟨509, "DU/2024/1597"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨507, "DU/2003/424"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_530
