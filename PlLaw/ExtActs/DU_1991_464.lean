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
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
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
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨12, "DU/2003/592"⟩, ⟨15, "DU/2003/592"⟩, ⟨16, "DU/2003/592"⟩, ⟨17, "DU/2003/592"⟩, ⟨21, "DU/2003/592"⟩, ⟨30, "DU/2009/1240"⟩, ⟨69, "DU/1981/122"⟩, ⟨92, "DU/1997/741"⟩, ⟨93, "DU/1964/93"⟩, ⟨110, "DU/2017/623"⟩, ⟨113, "DU/2009/1240"⟩, ⟨114, "DU/2003/592"⟩, ⟨117, "DU/2017/623"⟩, ⟨117, "DU/2005/1418"⟩, ⟨135, "DU/2017/623"⟩, ⟨137, "DU/2017/623"⟩, ⟨143, "DU/2009/1240"⟩, ⟨149, "DU/2017/623"⟩, ⟨150, "DU/2017/623"⟩, ⟨153, "DU/1997/939"⟩, ⟨166, "DU/2009/1240"⟩, ⟨170, "DU/2003/592"⟩, ⟨174, "DU/1964/93"⟩, ⟨175, "DU/2003/592"⟩, ⟨182, "DU/2004/880"⟩, ⟨184, "DU/2018/1089"⟩, ⟨203, "DU/2010/963"⟩, ⟨204, "DU/2001/906"⟩, ⟨207, "DU/2015/349"⟩, ⟨213, "DU/1997/741"⟩, ⟨225, "DU/2009/340"⟩, ⟨226, "DU/2010/963"⟩, ⟨257, "DU/2004/1291"⟩, ⟨275, "DU/1997/724"⟩, ⟨319, "DU/1994/600"⟩, ⟨322, "DU/1997/741"⟩, ⟨332, "DU/2018/1162"⟩, ⟨341, "DU/1960/168"⟩, ⟨343, "DU/1964/93"⟩, ⟨362, "DU/2018/1089"⟩, ⟨364, "DU/1997/741"⟩, ⟨366, "DU/2000/1037"⟩, ⟨367, "DU/2005/1538"⟩, ⟨368, "DU/2000/983"⟩, ⟨370, "DU/2003/592"⟩, ⟨372, "DU/2015/349"⟩, ⟨373, "DU/2007/427"⟩, ⟨373, "DU/2015/349"⟩, ⟨409, "DU/1960/168"⟩, ⟨429, "DU/2015/349"⟩, ⟨488, "DU/1964/93"⟩, ⟨496, "DU/1964/93"⟩, ⟨513, "DU/2004/880"⟩, ⟨533, "DU/1964/93"⟩, ⟨537, "DU/1964/93"⟩, ⟨538, "DU/1964/93"⟩, ⟨552, "DU/2011/981"⟩, ⟨564, "DU/2011/981"⟩, ⟨565, "DU/1964/93"⟩, ⟨573, "DU/2010/404"⟩, ⟨573, "DU/2007/590"⟩, ⟨584, "DU/1964/93"⟩, ⟨593, "DU/1964/93"⟩, ⟨607, "DU/1964/93"⟩, ⟨617, "DU/2001/24"⟩, ⟨639, "DU/2001/24"⟩, ⟨651, "DU/1964/93"⟩, ⟨660, "DU/1993/82"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨296, "DU/1990/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_464
