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
  | "DU/2002/1178" => .obowiazujacy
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
  | "DU/2024/1721" => .obowiazujacy
  | "DU/2024/850" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | "DU/2025/222" => .obowiazujacy
  | "DU/2025/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨81, "DU/1991/350"⟩, ⟨298, "DU/1971/114"⟩, ⟨335, "DU/2002/1679"⟩, ⟨367, "DU/1997/926"⟩, ⟨368, "DU/1991/350"⟩, ⟨369, "DU/1991/350"⟩, ⟨371, "DU/2004/535"⟩, ⟨371, "DU/2009/11"⟩, ⟨372, "DU/2012/362"⟩, ⟨373, "DU/1994/591"⟩, ⟨373, "DU/2017/1089"⟩, ⟨374, "DU/2016/1947"⟩, ⟨379, "DU/2002/1178"⟩, ⟨380, "DU/2009/1540"⟩, ⟨381, "DU/2009/1540"⟩, ⟨382, "DU/1999/930"⟩, ⟨414, "DU/2004/535"⟩, ⟨416, "DU/2004/535"⟩, ⟨422, "DU/2009/11"⟩, ⟨424, "DU/1991/350"⟩, ⟨430, "DU/1991/350"⟩, ⟨431, "DU/1991/350"⟩, ⟨432, "DU/1991/350"⟩, ⟨435, "DU/1992/86"⟩, ⟨437, "DU/2024/1685"⟩, ⟨438, "DU/2024/1685"⟩, ⟨439, "DU/2024/1685"⟩, ⟨445, "DU/2018/771"⟩, ⟨449, "DU/2018/771"⟩, ⟨479, "DU/2009/11"⟩, ⟨490, "DU/2009/11"⟩, ⟨491, "DU/2009/11"⟩, ⟨551, "DU/2012/362"⟩, ⟨552, "DU/2012/362"⟩, ⟨555, "DU/2012/362"⟩, ⟨556, "DU/2012/362"⟩, ⟨558, "DU/2012/362"⟩, ⟨587, "DU/1991/350"⟩, ⟨588, "DU/2015/1712"⟩, ⟨596, "DU/2017/648"⟩, ⟨602, "DU/2017/648"⟩, ⟨604, "DU/2017/648"⟩, ⟨611, "DU/2017/648"⟩, ⟨614, "DU/1991/350"⟩, ⟨621, "DU/1997/926"⟩, ⟨624, "DU/1997/926"⟩, ⟨627, "DU/1997/926"⟩, ⟨632, "DU/2024/1685"⟩, ⟨646, "DU/2016/1947"⟩, ⟨800, "DU/1998/1117"⟩, ⟨893, "DU/1966/151"⟩, ⟨1161, "DU/1966/151"⟩, ⟨1169, "DU/2024/1685"⟩, ⟨1169, "DU/2024/850"⟩, ⟨1170, "DU/2025/340"⟩, ⟨1170, "DU/2009/11"⟩, ⟨1171, "DU/2024/1721"⟩, ⟨1179, "DU/2024/1685"⟩, ⟨1180, "DU/2024/879"⟩, ⟨1182, "DU/2025/179"⟩, ⟨1183, "DU/2025/222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨376, "DU/1997/117"⟩, ⟨669, "DU/1997/117"⟩, ⟨1123, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_930
