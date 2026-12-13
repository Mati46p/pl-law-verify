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
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/2805" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2024/1565" => .obowiazujacy
  | "DU/2024/1588" => .uchylony
  | "DU/2024/1646" => .uchylony
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/628" => .uchylony
  | "DU/2024/838" => .uchylony
  | "DU/2024/850" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨85, "DU/2023/2760"⟩, ⟨85, "DU/2024/879"⟩, ⟨85, "DU/2024/1685"⟩, ⟨85, "DU/1997/926"⟩, ⟨108, "DU/1992/86"⟩, ⟨109, "DU/2023/295"⟩, ⟨109, "DU/2023/1598"⟩, ⟨109, "DU/2024/619"⟩, ⟨109, "DU/2024/1685"⟩, ⟨109, "DU/1994/591"⟩, ⟨1194, "DU/2024/1565"⟩, ⟨1194, "DU/2015/1844"⟩, ⟨1253, "DU/2024/1685"⟩, ⟨1253, "DU/2017/648"⟩, ⟨1254, "DU/2017/648"⟩, ⟨1255, "DU/2017/648"⟩, ⟨1336, "DU/1991/350"⟩, ⟨1346, "DU/1992/86"⟩, ⟨1349, "DU/2023/295"⟩, ⟨1349, "DU/2023/1598"⟩, ⟨1349, "DU/2024/619"⟩, ⟨1349, "DU/1994/591"⟩, ⟨1359, "DU/2023/2760"⟩, ⟨1359, "DU/2024/879"⟩, ⟨1359, "DU/1997/926"⟩, ⟨1383, "DU/1997/939"⟩, ⟨1384, "DU/2024/850"⟩, ⟨1384, "DU/2024/879"⟩, ⟨1384, "DU/1999/930"⟩, ⟨1388, "DU/2002/1270"⟩, ⟨1392, "DU/2016/1947"⟩, ⟨1396, "DU/2017/648"⟩, ⟨1400, "DU/2020/2320"⟩, ⟨1407, "DU/2021/2105"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨85, "DU/2023/2383"⟩, ⟨108, "DU/2023/2805"⟩, ⟨109, "DU/2023/120"⟩, ⟨1194, "DU/2024/838"⟩, ⟨1253, "DU/2024/1588"⟩, ⟨1336, "DU/2024/226"⟩, ⟨1346, "DU/2023/2805"⟩, ⟨1349, "DU/2023/120"⟩, ⟨1359, "DU/2023/2383"⟩, ⟨1383, "DU/2024/1646"⟩, ⟨1384, "DU/2024/628"⟩, ⟨1388, "DU/2024/935"⟩, ⟨1392, "DU/2023/615"⟩, ⟨1396, "DU/2024/1588"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1685
