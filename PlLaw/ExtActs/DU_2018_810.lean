import PlLaw.Ext

/-! DU/2018/810: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_810
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2016/1827" => .uchylony
  | "DU/2017/1405" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1999" => .obowiazujacy
  | "DU/2017/2134" => .uchylony
  | "DU/2017/2138" => .uchylony
  | "DU/2018/762" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/811"⟩, ⟨25, "DU/1997/943"⟩, ⟨31, "DU/2006/1635"⟩, ⟨32, "DU/2017/1566"⟩, ⟨32, "DU/2017/1999"⟩, ⟨32, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2134"⟩, ⟨25, "DU/2018/762"⟩, ⟨28, "DU/2017/2138"⟩, ⟨28, "DU/2004/94"⟩, ⟨31, "DU/2016/1827"⟩, ⟨32, "DU/2017/1405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_810
