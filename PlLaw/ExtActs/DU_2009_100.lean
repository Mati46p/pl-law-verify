import PlLaw.Ext

/-! DU/2009/100: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_100
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1420" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1964/93"⟩, ⟨34, "DU/2019/2019"⟩, ⟨35, "DU/2016/1920"⟩, ⟨36, "DU/2016/1920"⟩, ⟨36, "DU/1997/741"⟩, ⟨53, "DU/2009/1240"⟩, ⟨55, "DU/2019/2019"⟩, ⟨56, "DU/2019/2019"⟩, ⟨60, "DU/1964/296"⟩, ⟨64, "DU/2019/2019"⟩, ⟨66, "DU/1964/93"⟩, ⟨82, "DU/2019/2019"⟩, ⟨110, "DU/2000/1037"⟩, ⟨111, "DU/2000/1037"⟩, ⟨116, "DU/1964/93"⟩, ⟨127, "DU/2009/1240"⟩, ⟨128, "DU/2014/1146"⟩, ⟨128, "DU/2022/1079"⟩, ⟨133, "DU/2019/1572"⟩, ⟨134, "DU/2023/203"⟩, ⟨148, "DU/2016/831"⟩, ⟨157, "DU/2006/1658"⟩, ⟨157, "DU/2014/1146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨189, "DU/2005/1420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_100
