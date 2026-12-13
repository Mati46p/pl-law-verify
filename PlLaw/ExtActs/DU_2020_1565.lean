import PlLaw.Ext

/-! DU/2020/1565: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1565
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1088" => .obowiazujacy
  | "DU/2014/457" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/2533" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1527" => .obowiazujacy
  | "DU/2019/412" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1233" => .uchylony
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1546" => .uchylony
  | "DU/2020/247" => .uchylony
  | "DU/2020/833" => .uchylony
  | "DU/2020/843" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1199"⟩, ⟨4, "DU/2020/1291"⟩, ⟨4, "DU/2020/1428"⟩, ⟨4, "DU/2020/1492"⟩, ⟨4, "DU/1991/350"⟩, ⟨5, "DU/2020/1492"⟩, ⟨5, "DU/1992/86"⟩, ⟨6, "DU/2020/843"⟩, ⟨6, "DU/2020/1086"⟩, ⟨6, "DU/2020/1378"⟩, ⟨6, "DU/1997/348"⟩, ⟨13, "DU/2020/1378"⟩, ⟨13, "DU/2001/627"⟩, ⟨27, "DU/2006/1635"⟩, ⟨28, "DU/2018/9"⟩, ⟨31, "DU/2018/1356"⟩, ⟨31, "DU/2018/2533"⟩, ⟨31, "DU/2019/412"⟩, ⟨31, "DU/2019/1527"⟩, ⟨35, "DU/2019/1123"⟩, ⟨35, "DU/2020/875"⟩, ⟨53, "DU/2009/1240"⟩, ⟨56, "DU/2014/457"⟩, ⟨56, "DU/2014/1088"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1233"⟩, ⟨4, "DU/2020/1426"⟩, ⟨5, "DU/2020/1406"⟩, ⟨6, "DU/2020/833"⟩, ⟨13, "DU/2020/1219"⟩, ⟨27, "DU/2020/1546"⟩, ⟨28, "DU/2020/247"⟩, ⟨53, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1565
