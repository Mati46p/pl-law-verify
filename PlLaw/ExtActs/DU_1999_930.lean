import PlLaw.Ext

/-! DU/1999/930: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_930
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨300, "DU/1971/114"⟩, ⟨337, "DU/2002/1679"⟩, ⟨369, "DU/1997/926"⟩, ⟨370, "DU/1991/350"⟩, ⟨371, "DU/1991/350"⟩, ⟨374, "DU/2004/535"⟩, ⟨375, "DU/2009/11"⟩, ⟨376, "DU/2012/362"⟩, ⟨377, "DU/1994/591"⟩, ⟨377, "DU/2017/1089"⟩, ⟨378, "DU/2016/1947"⟩, ⟨385, "DU/2009/1540"⟩, ⟨386, "DU/2009/1540"⟩, ⟨387, "DU/1999/930"⟩, ⟨419, "DU/2004/535"⟩, ⟨421, "DU/2004/535"⟩, ⟨427, "DU/2009/11"⟩, ⟨428, "DU/2009/11"⟩, ⟨430, "DU/1991/350"⟩, ⟨436, "DU/1991/350"⟩, ⟨437, "DU/1991/350"⟩, ⟨438, "DU/1991/350"⟩, ⟨441, "DU/1992/86"⟩, ⟨444, "DU/2024/1685"⟩, ⟨445, "DU/2024/1685"⟩, ⟨446, "DU/2024/1685"⟩, ⟨452, "DU/2018/771"⟩, ⟨456, "DU/2018/771"⟩, ⟨486, "DU/2009/11"⟩, ⟨497, "DU/2009/11"⟩, ⟨498, "DU/2009/11"⟩, ⟨558, "DU/2012/362"⟩, ⟨559, "DU/2012/362"⟩, ⟨562, "DU/2012/362"⟩, ⟨563, "DU/2012/362"⟩, ⟨565, "DU/2012/362"⟩, ⟨594, "DU/1991/350"⟩, ⟨595, "DU/2015/1712"⟩, ⟨603, "DU/2017/648"⟩, ⟨610, "DU/2017/648"⟩, ⟨613, "DU/2017/648"⟩, ⟨620, "DU/2017/648"⟩, ⟨627, "DU/2017/648"⟩, ⟨630, "DU/1991/350"⟩, ⟨636, "DU/1997/926"⟩, ⟨637, "DU/1997/926"⟩, ⟨640, "DU/1997/926"⟩, ⟨643, "DU/1997/926"⟩, ⟨649, "DU/2024/1685"⟩, ⟨665, "DU/2016/1947"⟩, ⟨823, "DU/1998/1117"⟩, ⟨916, "DU/1966/151"⟩, ⟨1192, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨380, "DU/1997/117"⟩, ⟨688, "DU/1997/117"⟩, ⟨1154, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_930
