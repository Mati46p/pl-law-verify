import PlLaw.Ext

/-! DU/2019/1579: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1579
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/122" => .obowiazujacy
  | "DU/2017/2176" => .uchylony
  | "DU/2018/1454" => .uchylony
  | "DU/2018/1592" => .obowiazujacy
  | "DU/2018/1600" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2077" => .obowiazujacy
  | "DU/2019/1135" => .obowiazujacy
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1527" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/506" => .uchylony
  | "DU/2019/542" => .uchylony
  | "DU/2019/701" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/858" => .obowiazujacy
  | "DU/2019/870" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1629"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1403"⟩, ⟨0, "DU/1996/622"⟩, ⟨115, "DU/2019/1495"⟩, ⟨115, "DU/2019/1501"⟩, ⟨115, "DU/2019/1553"⟩, ⟨115, "DU/1966/151"⟩, ⟨118, "DU/2018/2077"⟩, ⟨118, "DU/2019/730"⟩, ⟨118, "DU/2019/858"⟩, ⟨118, "DU/2019/870"⟩, ⟨118, "DU/2019/1135"⟩, ⟨118, "DU/1997/553"⟩, ⟨119, "DU/1997/602"⟩, ⟨128, "DU/2019/1403"⟩, ⟨128, "DU/2019/1495"⟩, ⟨128, "DU/2019/1501"⟩, ⟨128, "DU/2019/1527"⟩, ⟨128, "DU/2001/627"⟩, ⟨137, "DU/2019/730"⟩, ⟨137, "DU/2019/1403"⟩, ⟨137, "DU/2013/21"⟩, ⟨218, "DU/2019/1403"⟩, ⟨218, "DU/2013/888"⟩, ⟨232, "DU/2018/1592"⟩, ⟨241, "DU/2019/1309"⟩, ⟨241, "DU/2019/1571"⟩, ⟨241, "DU/1990/95"⟩, ⟨243, "DU/2014/40"⟩, ⟨276, "DU/2015/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1454"⟩, ⟨115, "DU/2019/1438"⟩, ⟨118, "DU/2018/1600"⟩, ⟨119, "DU/2018/1990"⟩, ⟨128, "DU/2019/1396"⟩, ⟨137, "DU/2019/701"⟩, ⟨218, "DU/2019/542"⟩, ⟨241, "DU/2019/506"⟩, ⟨243, "DU/2017/2176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1579
