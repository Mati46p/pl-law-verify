import PlLaw.Ext

/-! DU/2019/1802: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1802
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/883" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/243" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/670" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2019/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/912"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2019/1655"⟩, ⟨0, "DU/2003/535"⟩, ⟨127, "DU/2019/1469"⟩, ⟨127, "DU/2019/1495"⟩, ⟨127, "DU/2019/1649"⟩, ⟨127, "DU/2019/1655"⟩, ⟨127, "DU/2019/1798"⟩, ⟨127, "DU/1964/296"⟩, ⟨128, "DU/2019/1043"⟩, ⟨128, "DU/2019/1469"⟩, ⟨128, "DU/2019/1553"⟩, ⟨128, "DU/2019/1655"⟩, ⟨128, "DU/2005/1398"⟩, ⟨129, "DU/2019/55"⟩, ⟨129, "DU/2019/730"⟩, ⟨129, "DU/2019/912"⟩, ⟨129, "DU/2019/1495"⟩, ⟨129, "DU/2007/850"⟩, ⟨132, "DU/2019/730"⟩, ⟨132, "DU/2007/1378"⟩, ⟨142, "DU/2019/326"⟩, ⟨142, "DU/2019/912"⟩, ⟨142, "DU/2019/1655"⟩, ⟨142, "DU/2015/978"⟩, ⟨157, "DU/2019/55"⟩, ⟨157, "DU/2019/912"⟩, ⟨157, "DU/2019/1214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/498"⟩, ⟨127, "DU/2019/1460"⟩, ⟨128, "DU/2019/785"⟩, ⟨129, "DU/2016/883"⟩, ⟨132, "DU/2019/670"⟩, ⟨142, "DU/2019/243"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1802
