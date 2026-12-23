import PlLaw.Ext

/-! DU/2020/2023: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2023
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/912" => .obowiazujacy
  | "DU/2019/1666" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/293" => .uchylony
  | "DU/2020/1409" => .uchylony
  | "DU/2020/1546" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1648" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/35" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨39, "DU/2019/2020"⟩, ⟨39, "DU/2020/322"⟩, ⟨39, "DU/2003/1176"⟩, ⟨46, "DU/2006/1043"⟩, ⟨47, "DU/2020/1565"⟩, ⟨47, "DU/2006/1635"⟩, ⟨54, "DU/2011/1386"⟩, ⟨58, "DU/2012/769"⟩, ⟨59, "DU/2013/1650"⟩, ⟨67, "DU/2017/2201"⟩, ⟨67, "DU/2018/138"⟩, ⟨67, "DU/2018/650"⟩, ⟨67, "DU/2018/730"⟩, ⟨67, "DU/2018/912"⟩, ⟨67, "DU/2018/1000"⟩, ⟨67, "DU/2018/1115"⟩, ⟨67, "DU/2018/1693"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/35"⟩, ⟨39, "DU/2019/1666"⟩, ⟨45, "DU/2020/1409"⟩, ⟨45, "DU/2004/1001"⟩, ⟨46, "DU/2019/293"⟩, ⟨47, "DU/2020/1546"⟩, ⟨54, "DU/2020/1648"⟩, ⟨59, "DU/2003/1175"⟩, ⟨60, "DU/2003/1175"⟩, ⟨67, "DU/2017/2183"⟩, ⟨67, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2023
