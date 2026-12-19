import PlLaw.Ext

/-! DU/2024/1685: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1685
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨81, "DU/1997/926"⟩, ⟨103, "DU/1992/86"⟩, ⟨104, "DU/1994/591"⟩, ⟨1155, "DU/2015/1844"⟩, ⟨1211, "DU/2017/648"⟩, ⟨1212, "DU/2017/648"⟩, ⟨1213, "DU/2017/648"⟩, ⟨1292, "DU/1991/350"⟩, ⟨1301, "DU/1992/86"⟩, ⟨1302, "DU/2024/1685"⟩, ⟨1303, "DU/2024/1685"⟩, ⟨1304, "DU/1994/591"⟩, ⟨1314, "DU/1997/926"⟩, ⟨1320, "DU/2024/1685"⟩, ⟨1391, "DU/2016/1947"⟩, ⟨1393, "DU/2016/1947"⟩, ⟨1450, "DU/2010/618"⟩, ⟨1523, "DU/1991/350"⟩, ⟨1586, "DU/1997/939"⟩, ⟨1587, "DU/1999/930"⟩, ⟨1591, "DU/2002/1270"⟩, ⟨1594, "DU/1997/926"⟩, ⟨1595, "DU/2016/1947"⟩, ⟨1599, "DU/2017/648"⟩, ⟨1603, "DU/2020/2320"⟩, ⟨1610, "DU/2021/2105"⟩, ⟨1779, "DU/1992/86"⟩, ⟨1779, "DU/1999/930"⟩, ⟨1779, "DU/2017/648"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1685
