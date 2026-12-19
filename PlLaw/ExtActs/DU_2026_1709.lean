import PlLaw.Ext

/-! DU/2026/1709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1994/414"⟩, ⟨19, "DU/2003/789"⟩, ⟨28, "DU/2008/1227"⟩, ⟨30, "DU/2017/1566"⟩, ⟨31, "DU/2017/1566"⟩, ⟨32, "DU/1994/414"⟩, ⟨36, "DU/1989/163"⟩, ⟨38, "DU/2003/1568"⟩, ⟨39, "DU/2003/1568"⟩, ⟨47, "DU/2004/880"⟩, ⟨47, "DU/2003/1568"⟩, ⟨48, "DU/1995/78"⟩, ⟨51, "DU/1960/168"⟩, ⟨53, "DU/1991/131"⟩, ⟨55, "DU/2003/721"⟩, ⟨59, "DU/2003/721"⟩, ⟨61, "DU/2003/721"⟩, ⟨62, "DU/2003/721"⟩, ⟨64, "DU/2003/721"⟩, ⟨64, "DU/2017/1566"⟩, ⟨65, "DU/2017/1566"⟩, ⟨67, "DU/1991/444"⟩, ⟨67, "DU/2004/880"⟩, ⟨72, "DU/2003/789"⟩, ⟨75, "DU/2010/963"⟩, ⟨76, "DU/2010/963"⟩, ⟨78, "DU/2009/340"⟩, ⟨83, "DU/2008/1227"⟩, ⟨83, "DU/1960/168"⟩, ⟨85, "DU/1997/348"⟩, ⟨92, "DU/1997/741"⟩, ⟨95, "DU/1985/60"⟩, ⟨96, "DU/2010/675"⟩, ⟨102, "DU/1997/741"⟩, ⟨110, "DU/1997/741"⟩, ⟨112, "DU/1997/553"⟩, ⟨120, "DU/1994/414"⟩, ⟨123, "DU/1997/348"⟩, ⟨133, "DU/2011/981"⟩, ⟨138, "DU/2003/789"⟩, ⟨142, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1709
