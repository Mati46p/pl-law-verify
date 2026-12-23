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
  | "DU/2010/1228" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨15, "DU/2020/2320"⟩, ⟨17, "DU/2018/649"⟩, ⟨33, "DU/2018/649"⟩, ⟨35, "DU/2018/649"⟩, ⟨62, "DU/1964/93"⟩, ⟨62, "DU/2007/1378"⟩, ⟨62, "DU/2011/887"⟩, ⟨63, "DU/2007/1378"⟩, ⟨63, "DU/1997/557"⟩, ⟨64, "DU/2011/715"⟩, ⟨66, "DU/1997/939"⟩, ⟨94, "DU/1997/939"⟩, ⟨126, "DU/1960/168"⟩, ⟨139, "DU/2007/1378"⟩, ⟨140, "DU/1997/939"⟩, ⟨143, "DU/1964/296"⟩, ⟨207, "DU/2007/1378"⟩, ⟨208, "DU/2007/1378"⟩, ⟨209, "DU/2011/887"⟩, ⟨299, "DU/2002/1679"⟩, ⟨310, "DU/1997/939"⟩, ⟨314, "DU/2002/676"⟩, ⟨315, "DU/2006/709"⟩, ⟨316, "DU/1990/179"⟩, ⟨317, "DU/2018/138"⟩, ⟨318, "DU/2018/729"⟩, ⟨319, "DU/2016/1947"⟩, ⟨323, "DU/2006/1119"⟩, ⟨324, "DU/1995/59"⟩, ⟨325, "DU/2006/708"⟩, ⟨326, "DU/1990/462"⟩, ⟨330, "DU/1966/151"⟩, ⟨332, "DU/1966/151"⟩, ⟨333, "DU/1996/491"⟩, ⟨334, "DU/2001/1353"⟩, ⟨335, "DU/2002/1679"⟩, ⟨351, "DU/2002/1679"⟩, ⟨354, "DU/2010/1427"⟩, ⟨355, "DU/1995/439"⟩, ⟨356, "DU/2018/647"⟩, ⟨357, "DU/1997/769"⟩, ⟨358, "DU/2019/55"⟩, ⟨359, "DU/1966/151"⟩, ⟨360, "DU/2010/1427"⟩, ⟨413, "DU/2007/1378"⟩, ⟨441, "DU/2010/1228"⟩, ⟨488, "DU/2018/646"⟩, ⟨490, "DU/1964/93"⟩, ⟨491, "DU/1964/93"⟩, ⟨493, "DU/1964/93"⟩, ⟨494, "DU/1964/93"⟩, ⟨509, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨527, "DU/2003/424"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_530
