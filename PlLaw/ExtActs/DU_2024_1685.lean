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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨88, "DU/1997/926"⟩, ⟨111, "DU/1992/86"⟩, ⟨112, "DU/1994/591"⟩, ⟨1177, "DU/2015/1844"⟩, ⟨1233, "DU/2017/648"⟩, ⟨1234, "DU/2017/648"⟩, ⟨1235, "DU/2017/648"⟩, ⟨1315, "DU/1991/350"⟩, ⟨1324, "DU/1992/86"⟩, ⟨1327, "DU/1994/591"⟩, ⟨1337, "DU/1997/926"⟩, ⟨1413, "DU/2016/1947"⟩, ⟨1415, "DU/2016/1947"⟩, ⟨1473, "DU/2010/618"⟩, ⟨1546, "DU/1991/350"⟩, ⟨1609, "DU/1997/939"⟩, ⟨1610, "DU/1999/930"⟩, ⟨1614, "DU/2002/1270"⟩, ⟨1618, "DU/2016/1947"⟩, ⟨1622, "DU/2017/648"⟩, ⟨1626, "DU/2020/2320"⟩, ⟨1633, "DU/2021/2105"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1685
