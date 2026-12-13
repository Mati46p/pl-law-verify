import PlLaw.Ext

/-! DU/2019/1520: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1520
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1078" => .obowiazujacy
  | "DU/2019/1115" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1148" => .uchylony
  | "DU/2019/1169" => .uchylony
  | "DU/2019/1287" => .obowiazujacy
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1350" => .uchylony
  | "DU/2019/1435" => .obowiazujacy
  | "DU/2019/1481" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1517" => .obowiazujacy
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/694" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | "DU/2019/768" => .uchylony
  | "DU/2019/864" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2019/924" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨80, "DU/2019/730"⟩, ⟨80, "DU/2019/1435"⟩, ⟨80, "DU/2019/1495"⟩, ⟨80, "DU/2019/1517"⟩, ⟨80, "DU/1997/348"⟩, ⟨85, "DU/2019/924"⟩, ⟨85, "DU/2019/1018"⟩, ⟨85, "DU/2019/1495"⟩, ⟨85, "DU/1997/926"⟩, ⟨109, "DU/1997/939"⟩, ⟨112, "DU/2018/2192"⟩, ⟨112, "DU/2018/2193"⟩, ⟨112, "DU/2018/2227"⟩, ⟨112, "DU/2018/2354"⟩, ⟨112, "DU/2019/694"⟩, ⟨112, "DU/1999/930"⟩, ⟨115, "DU/2019/1123"⟩, ⟨115, "DU/2019/1495"⟩, ⟨115, "DU/2019/1501"⟩, ⟨115, "DU/2009/11"⟩, ⟨136, "DU/2019/730"⟩, ⟨136, "DU/2016/1947"⟩, ⟨141, "DU/2018/723"⟩, ⟨145, "DU/2019/1018"⟩, ⟨148, "DU/2019/1495"⟩, ⟨148, "DU/2018/646"⟩, ⟨158, "DU/2018/2219"⟩, ⟨158, "DU/2019/492"⟩, ⟨158, "DU/2019/730"⟩, ⟨158, "DU/2019/959"⟩, ⟨158, "DU/2011/654"⟩, ⟨159, "DU/2019/1078"⟩, ⟨159, "DU/2019/1287"⟩, ⟨159, "DU/1991/425"⟩, ⟨159, "DU/2017/59"⟩, ⟨161, "DU/2010/618"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2174"⟩, ⟨80, "DU/2019/755"⟩, ⟨85, "DU/2019/900"⟩, ⟨109, "DU/2018/2187"⟩, ⟨112, "DU/2018/1958"⟩, ⟨115, "DU/2019/864"⟩, ⟨136, "DU/2019/768"⟩, ⟨141, "DU/2019/1115"⟩, ⟨144, "DU/2019/1169"⟩, ⟨148, "DU/2019/1292"⟩, ⟨158, "DU/2018/2190"⟩, ⟨159, "DU/2019/1481"⟩, ⟨159, "DU/2019/1148"⟩, ⟨161, "DU/2019/1350"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1520
