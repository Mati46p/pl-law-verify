import PlLaw.Ext

/-! DU/1991/464: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_464
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1230" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨12, "DU/2003/592"⟩, ⟨15, "DU/2003/592"⟩, ⟨16, "DU/2003/592"⟩, ⟨17, "DU/2003/592"⟩, ⟨21, "DU/2003/592"⟩, ⟨30, "DU/2009/1240"⟩, ⟨68, "DU/1981/122"⟩, ⟨90, "DU/1997/741"⟩, ⟨91, "DU/1964/93"⟩, ⟨104, "DU/2017/623"⟩, ⟨107, "DU/2009/1240"⟩, ⟨108, "DU/2003/592"⟩, ⟨111, "DU/2017/623"⟩, ⟨111, "DU/2005/1418"⟩, ⟨129, "DU/2017/623"⟩, ⟨138, "DU/2009/1240"⟩, ⟨144, "DU/2017/623"⟩, ⟨145, "DU/2017/623"⟩, ⟨148, "DU/1997/939"⟩, ⟨162, "DU/1964/93"⟩, ⟨163, "DU/2003/592"⟩, ⟨170, "DU/2004/880"⟩, ⟨172, "DU/2018/1089"⟩, ⟨192, "DU/2010/963"⟩, ⟨192, "DU/2001/906"⟩, ⟨196, "DU/2015/349"⟩, ⟨203, "DU/1997/741"⟩, ⟨215, "DU/2009/340"⟩, ⟨216, "DU/2010/963"⟩, ⟨247, "DU/2004/1291"⟩, ⟨266, "DU/1997/724"⟩, ⟨309, "DU/1994/600"⟩, ⟨312, "DU/1997/741"⟩, ⟨322, "DU/2018/1162"⟩, ⟨331, "DU/1960/168"⟩, ⟨333, "DU/1964/93"⟩, ⟨352, "DU/2018/1089"⟩, ⟨354, "DU/1997/741"⟩, ⟨356, "DU/2000/1037"⟩, ⟨357, "DU/2005/1538"⟩, ⟨358, "DU/2000/983"⟩, ⟨360, "DU/2003/592"⟩, ⟨362, "DU/2015/349"⟩, ⟨363, "DU/2007/427"⟩, ⟨363, "DU/2015/349"⟩, ⟨398, "DU/1960/168"⟩, ⟨418, "DU/2015/349"⟩, ⟨478, "DU/1964/93"⟩, ⟨487, "DU/1964/93"⟩, ⟨504, "DU/2004/880"⟩, ⟨524, "DU/1964/93"⟩, ⟨528, "DU/1964/93"⟩, ⟨529, "DU/1964/93"⟩, ⟨543, "DU/2011/981"⟩, ⟨555, "DU/2011/981"⟩, ⟨556, "DU/1964/93"⟩, ⟨564, "DU/2010/404"⟩, ⟨564, "DU/2007/590"⟩, ⟨575, "DU/1964/93"⟩, ⟨585, "DU/1964/93"⟩, ⟨599, "DU/1964/93"⟩, ⟨609, "DU/2001/24"⟩, ⟨631, "DU/2001/24"⟩, ⟨643, "DU/1964/93"⟩, ⟨652, "DU/1993/82"⟩, ⟨656, "DU/1997/769"⟩, ⟨657, "DU/2024/1089"⟩, ⟨658, "DU/2025/680"⟩, ⟨660, "DU/2024/1230"⟩, ⟨662, "DU/1996/561"⟩, ⟨662, "DU/2016/2260"⟩, ⟨663, "DU/2025/620"⟩, ⟨667, "DU/2001/733"⟩, ⟨668, "DU/2017/624"⟩, ⟨669, "DU/2017/624"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨287, "DU/1990/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_464
