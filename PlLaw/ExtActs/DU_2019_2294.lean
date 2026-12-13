import PlLaw.Ext

/-! DU/2019/2294: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2294
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/439" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2017/2192" => .uchylony
  | "DU/2018/1302" => .uchylony
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2224" => .uchylony
  | "DU/2019/1000" => .uchylony
  | "DU/2019/1397" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1751" => .obowiazujacy
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/649" => .uchylony
  | "DU/2019/653" => .uchylony
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/756" => .uchylony
  | "DU/2019/848" => .obowiazujacy
  | "DU/2019/934" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/848"⟩, ⟨0, "DU/2019/1590"⟩, ⟨0, "DU/2005/565"⟩, ⟨10, "DU/2019/730"⟩, ⟨10, "DU/1995/439"⟩, ⟨11, "DU/2002/1270"⟩, ⟨13, "DU/2019/1495"⟩, ⟨13, "DU/2019/1556"⟩, ⟨13, "DU/2019/1751"⟩, ⟨13, "DU/2006/1635"⟩, ⟨14, "DU/2019/730"⟩, ⟨14, "DU/2010/1131"⟩, ⟨17, "DU/2010/1427"⟩, ⟨31, "DU/2014/498"⟩, ⟨32, "DU/2019/730"⟩, ⟨32, "DU/2014/1741"⟩, ⟨35, "DU/2019/492"⟩, ⟨35, "DU/2019/730"⟩, ⟨35, "DU/2016/781"⟩, ⟨44, "DU/2019/60"⟩, ⟨44, "DU/2019/848"⟩, ⟨44, "DU/2019/934"⟩, ⟨44, "DU/2019/1403"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/700"⟩, ⟨10, "DU/2019/649"⟩, ⟨11, "DU/2018/1302"⟩, ⟨12, "DU/2018/1954"⟩, ⟨12, "DU/2004/1800"⟩, ⟨13, "DU/2019/1000"⟩, ⟨14, "DU/2019/653"⟩, ⟨17, "DU/2019/1397"⟩, ⟨31, "DU/2019/756"⟩, ⟨32, "DU/2018/2224"⟩, ⟨35, "DU/2017/2192"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2294
