import PlLaw.Ext

/-! DU/2022/2642: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2642
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/2175" => .uchylony
  | "DU/2020/1500" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2021/1041" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1097" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2589" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/1170"⟩, ⟨26, "DU/2022/1002"⟩, ⟨26, "DU/2022/1768"⟩, ⟨26, "DU/2022/1783"⟩, ⟨26, "DU/2022/2589"⟩, ⟨26, "DU/2022/2600"⟩, ⟨26, "DU/1997/602"⟩, ⟨27, "DU/2001/43"⟩, ⟨28, "DU/2021/1080"⟩, ⟨28, "DU/2021/1236"⟩, ⟨28, "DU/2022/655"⟩, ⟨28, "DU/2022/1259"⟩, ⟨28, "DU/2022/1933"⟩, ⟨28, "DU/2001/1070"⟩, ⟨29, "DU/2001/1545"⟩, ⟨32, "DU/2022/1715"⟩, ⟨32, "DU/2022/1846"⟩, ⟨32, "DU/2022/2185"⟩, ⟨32, "DU/2002/1112"⟩, ⟨35, "DU/2018/1137"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1041"⟩, ⟨26, "DU/2022/988"⟩, ⟨27, "DU/2022/1097"⟩, ⟨28, "DU/2020/2072"⟩, ⟨29, "DU/2018/2175"⟩, ⟨32, "DU/2022/1235"⟩, ⟨35, "DU/2020/1500"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2642
