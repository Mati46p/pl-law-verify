import PlLaw.Ext

/-! DU/2009/157: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_157
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1410" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2018/1668"⟩, ⟨25, "DU/1980/18"⟩, ⟨85, "DU/2001/1070"⟩, ⟨85, "DU/2016/177"⟩, ⟨101, "DU/2001/1070"⟩, ⟨102, "DU/1998/1125"⟩, ⟨135, "DU/2001/1198"⟩, ⟨197, "DU/2002/1679"⟩, ⟨430, "DU/1999/636"⟩, ⟨492, "DU/2002/1679"⟩, ⟨505, "DU/2002/1679"⟩, ⟨532, "DU/2019/2019"⟩, ⟨556, "DU/1998/1125"⟩, ⟨559, "DU/1998/1118"⟩, ⟨572, "DU/2009/1240"⟩, ⟨573, "DU/1994/591"⟩, ⟨577, "DU/1997/741"⟩, ⟨578, "DU/2016/2259"⟩, ⟨578, "DU/1994/591"⟩, ⟨582, "DU/2016/177"⟩, ⟨583, "DU/2017/1139"⟩, ⟨593, "DU/1991/31"⟩, ⟨594, "DU/2018/646"⟩, ⟨595, "DU/1997/776"⟩, ⟨600, "DU/1994/83"⟩, ⟨601, "DU/1991/350"⟩, ⟨616, "DU/1992/86"⟩, ⟨621, "DU/1992/86"⟩, ⟨623, "DU/1994/591"⟩, ⟨639, "DU/2001/1070"⟩, ⟨640, "DU/2001/1070"⟩, ⟨646, "DU/1997/753"⟩, ⟨647, "DU/1997/753"⟩, ⟨648, "DU/1997/753"⟩, ⟨651, "DU/1997/753"⟩, ⟨672, "DU/1998/1125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨686, "DU/2005/1410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_157
