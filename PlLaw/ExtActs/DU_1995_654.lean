import PlLaw.Ext

/-! DU/1995/654: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_654
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/270" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2026/39" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/93"⟩, ⟨16, "DU/1997/938"⟩, ⟨22, "DU/1997/940"⟩, ⟨23, "DU/2004/1546"⟩, ⟨34, "DU/2004/1546"⟩, ⟨61, "DU/1964/93"⟩, ⟨92, "DU/2026/986"⟩, ⟨94, "DU/1982/210"⟩, ⟨98, "DU/2013/1304"⟩, ⟨98, "DU/2026/986"⟩, ⟨105, "DU/2006/1844"⟩, ⟨106, "DU/2006/1844"⟩, ⟨121, "DU/2002/1922"⟩, ⟨126, "DU/2022/1488"⟩, ⟨134, "DU/2001/27"⟩, ⟨147, "DU/2003/873"⟩, ⟨158, "DU/2003/873"⟩, ⟨160, "DU/2003/873"⟩, ⟨161, "DU/2019/1818"⟩, ⟨171, "DU/1991/350"⟩, ⟨172, "DU/1992/86"⟩, ⟨173, "DU/1998/930"⟩, ⟨174, "DU/2004/535"⟩, ⟨184, "DU/2018/1540"⟩, ⟨195, "DU/2001/733"⟩, ⟨205, "DU/1992/86"⟩, ⟨209, "DU/2001/733"⟩, ⟨215, "DU/1982/210"⟩, ⟨223, "DU/2021/11"⟩, ⟨250, "DU/2001/733"⟩, ⟨251, "DU/2017/1529"⟩, ⟨258, "DU/2008/1459"⟩, ⟨259, "DU/2019/1696"⟩, ⟨260, "DU/2015/1777"⟩, ⟨267, "DU/2003/873"⟩, ⟨268, "DU/2004/1546"⟩, ⟨281, "DU/1983/207"⟩, ⟨288, "DU/2006/1844"⟩, ⟨289, "DU/2001/733"⟩, ⟨290, "DU/1996/32"⟩, ⟨319, "DU/2001/734"⟩, ⟨330, "DU/2001/734"⟩, ⟨336, "DU/2003/873"⟩, ⟨339, "DU/2003/873"⟩, ⟨342, "DU/2006/1844"⟩, ⟨354, "DU/2001/733"⟩, ⟨365, "DU/2001/733"⟩, ⟨379, "DU/2006/1844"⟩, ⟨385, "DU/1996/32"⟩, ⟨394, "DU/1998/1118"⟩, ⟨399, "DU/1998/1118"⟩, ⟨411, "DU/2006/1844"⟩, ⟨413, "DU/2001/733"⟩, ⟨414, "DU/1997/741"⟩, ⟨416, "DU/2006/1844"⟩, ⟨428, "DU/1994/414"⟩, ⟨428, "DU/2006/1844"⟩, ⟨430, "DU/1997/741"⟩, ⟨443, "DU/1997/939"⟩, ⟨450, "DU/1994/388"⟩, ⟨451, "DU/1994/388"⟩, ⟨452, "DU/1994/388"⟩, ⟨456, "DU/1997/741"⟩, ⟨463, "DU/2026/986"⟩, ⟨465, "DU/2026/39"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨460, "DU/1947/270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_654
