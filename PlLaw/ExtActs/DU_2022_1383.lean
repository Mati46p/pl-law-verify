import PlLaw.Ext

/-! DU/2022/1383: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1383
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1342" => .obowiazujacy
  | "DU/2021/2354" => .uchylony
  | "DU/2021/628" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2022/1264" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1324" => .uchylony
  | "DU/2022/1378" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/690" => .uchylony
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨41, "DU/2003/1176"⟩, ⟨53, "DU/2022/830"⟩, ⟨53, "DU/2022/1079"⟩, ⟨67, "DU/2011/235"⟩, ⟨77, "DU/2022/91"⟩, ⟨77, "DU/2022/583"⟩, ⟨77, "DU/2022/830"⟩, ⟨77, "DU/2022/835"⟩, ⟨77, "DU/2013/1650"⟩, ⟨89, "DU/2015/478"⟩, ⟨92, "DU/2022/655"⟩, ⟨92, "DU/2022/1079"⟩, ⟨92, "DU/2022/1116"⟩, ⟨92, "DU/2017/59"⟩, ⟨103, "DU/2022/1079"⟩, ⟨103, "DU/2022/1115"⟩, ⟨103, "DU/2022/1265"⟩, ⟨103, "DU/1998/887"⟩, ⟨105, "DU/2021/1342"⟩, ⟨105, "DU/2009/1708"⟩, ⟨105, "DU/2011/1038"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2022/1264"⟩, ⟨53, "DU/2022/690"⟩, ⟨53, "DU/2004/1001"⟩, ⟨67, "DU/2022/1324"⟩, ⟨77, "DU/2021/2354"⟩, ⟨89, "DU/2022/1378"⟩, ⟨92, "DU/2021/1082"⟩, ⟨103, "DU/2022/1009"⟩, ⟨105, "DU/2021/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1383
