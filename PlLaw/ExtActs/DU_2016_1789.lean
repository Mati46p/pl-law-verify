import PlLaw.Ext

/-! DU/2016/1789: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1789
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2004/1203" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1995/433"⟩, ⟨7, "DU/2000/1250"⟩, ⟨10, "DU/1991/444"⟩, ⟨11, "DU/1995/433"⟩, ⟨13, "DU/2009/1240"⟩, ⟨33, "DU/2000/1250"⟩, ⟨44, "DU/1991/444"⟩, ⟨45, "DU/2000/1250"⟩, ⟨49, "DU/2006/1658"⟩, ⟨49, "DU/2014/1146"⟩, ⟨62, "DU/1996/561"⟩, ⟨62, "DU/1981/122"⟩, ⟨66, "DU/2000/1250"⟩, ⟨67, "DU/2006/1658"⟩, ⟨77, "DU/1974/141"⟩, ⟨107, "DU/1974/141"⟩, ⟨108, "DU/1974/141"⟩, ⟨111, "DU/1974/141"⟩, ⟨114, "DU/1995/433"⟩, ⟨116, "DU/1995/433"⟩, ⟨117, "DU/1995/433"⟩, ⟨118, "DU/1960/168"⟩, ⟨120, "DU/2000/306"⟩, ⟨132, "DU/2000/306"⟩, ⟨159, "DU/1964/93"⟩, ⟨163, "DU/1964/93"⟩, ⟨171, "DU/1964/93"⟩, ⟨179, "DU/1994/591"⟩, ⟨191, "DU/1995/433"⟩, ⟨192, "DU/1995/433"⟩, ⟨193, "DU/2004/1203"⟩, ⟨194, "DU/1995/433"⟩, ⟨199, "DU/1995/433"⟩, ⟨265, "DU/1995/433"⟩, ⟨287, "DU/1964/296"⟩, ⟨287, "DU/1966/151"⟩, ⟨288, "DU/1964/296"⟩, ⟨307, "DU/1966/151"⟩, ⟨310, "DU/1964/93"⟩, ⟨327, "DU/1991/444"⟩, ⟨362, "DU/1964/93"⟩, ⟨404, "DU/1994/600"⟩, ⟨407, "DU/1997/741"⟩, ⟨409, "DU/1981/122"⟩, ⟨412, "DU/2000/1250"⟩, ⟨413, "DU/2000/1250"⟩, ⟨421, "DU/1997/741"⟩, ⟨436, "DU/1994/591"⟩, ⟨446, "DU/1995/654"⟩, ⟨455, "DU/2016/1202"⟩, ⟨477, "DU/1995/433"⟩, ⟨492, "DU/1995/433"⟩, ⟨513, "DU/1994/414"⟩, ⟨514, "DU/1994/414"⟩, ⟨515, "DU/1994/414"⟩, ⟨517, "DU/1995/433"⟩, ⟨546, "DU/1995/433"⟩, ⟨552, "DU/1997/741"⟩, ⟨573, "DU/1995/433"⟩, ⟨577, "DU/1997/741"⟩, ⟨577, "DU/1964/93"⟩, ⟨582, "DU/1995/433"⟩, ⟨586, "DU/1990/462"⟩, ⟨590, "DU/1994/388"⟩, ⟨632, "DU/2000/1250"⟩, ⟨655, "DU/1997/741"⟩, ⟨687, "DU/1995/433"⟩, ⟨694, "DU/1974/141"⟩, ⟨700, "DU/1994/591"⟩, ⟨739, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/2001/679"⟩, ⟨222, "DU/2001/804"⟩, ⟨276, "DU/2004/177"⟩, ⟨453, "DU/2004/177"⟩, ⟨586, "DU/2001/298"⟩, ⟨652, "DU/1996/493"⟩, ⟨688, "DU/1996/405"⟩, ⟨701, "DU/1996/405"⟩, ⟨702, "DU/1996/405"⟩, ⟨703, "DU/1996/405"⟩, ⟨711, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1789
