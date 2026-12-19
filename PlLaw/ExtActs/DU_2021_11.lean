import PlLaw.Ext

/-! DU/2021/11: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_11
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1533" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨1, "DU/1964/296"⟩, ⟨1, "DU/1992/86"⟩, ⟨1, "DU/1996/32"⟩, ⟨1, "DU/2001/27"⟩, ⟨1, "DU/2003/717"⟩, ⟨1, "DU/2008/1459"⟩, ⟨1, "DU/2015/1322"⟩, ⟨1, "DU/2015/1777"⟩, ⟨1, "DU/2018/1540"⟩, ⟨1, "DU/1964/93"⟩, ⟨2, "DU/1966/151"⟩, ⟨3, "DU/1990/462"⟩, ⟨4, "DU/1992/86"⟩, ⟨5, "DU/1994/388"⟩, ⟨6, "DU/1994/414"⟩, ⟨15, "DU/1985/60"⟩, ⟨72, "DU/1995/654"⟩, ⟨84, "DU/2017/1529"⟩, ⟨104, "DU/2001/734"⟩, ⟨125, "DU/1996/32"⟩, ⟨130, "DU/1991/350"⟩, ⟨133, "DU/1997/741"⟩, ⟨134, "DU/2001/27"⟩, ⟨138, "DU/2001/734"⟩, ⟨159, "DU/2018/1716"⟩, ⟨160, "DU/1997/348"⟩, ⟨179, "DU/2001/733"⟩, ⟨180, "DU/1995/654"⟩, ⟨180, "DU/2021/11"⟩, ⟨190, "DU/2001/734"⟩, ⟨193, "DU/2003/717"⟩, ⟨247, "DU/2008/1459"⟩, ⟨248, "DU/2009/340"⟩, ⟨249, "DU/2015/1322"⟩, ⟨250, "DU/2015/1925"⟩, ⟨251, "DU/2015/1777"⟩, ⟨254, "DU/2017/1529"⟩, ⟨262, "DU/1995/654"⟩, ⟨302, "DU/2018/138"⟩, ⟨303, "DU/2018/756"⟩, ⟨303, "DU/1964/93"⟩, ⟨304, "DU/2018/1540"⟩, ⟨326, "DU/2001/733"⟩, ⟨331, "DU/2020/374"⟩, ⟨332, "DU/2018/646"⟩, ⟨332, "DU/2003/873"⟩, ⟨339, "DU/2001/734"⟩, ⟨342, "DU/2001/734"⟩, ⟨344, "DU/2001/734"⟩, ⟨345, "DU/2001/734"⟩, ⟨346, "DU/2001/734"⟩, ⟨349, "DU/2001/734"⟩, ⟨372, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨215, "DU/2015/1705"⟩, ⟨370, "DU/2003/1966"⟩, ⟨453, "DU/2004/1533"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_11
