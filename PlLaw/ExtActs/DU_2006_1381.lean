import PlLaw.Ext

/-! DU/2006/1381: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1381
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1065" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2017/1369" => .uchylony
  | "DU/2017/1503" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2137" => .uchylony
  | "DU/2017/2409" => .obowiazujacy
  | "DU/2017/2451" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1381"⟩, ⟨1, "DU/2016/1948"⟩, ⟨1, "DU/2017/379"⟩, ⟨1, "DU/2017/1926"⟩, ⟨1, "DU/2017/2409"⟩, ⟨2, "DU/2017/624"⟩, ⟨2, "DU/2017/1503"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2017/379"⟩, ⟨4, "DU/2017/1926"⟩, ⟨4, "DU/2017/2409"⟩, ⟨5, "DU/2017/624"⟩, ⟨5, "DU/2017/1503"⟩, ⟨19, "DU/2016/1947"⟩, ⟨52, "DU/2009/1240"⟩, ⟨60, "DU/2009/1240"⟩, ⟨96, "DU/2008/634"⟩, ⟨125, "DU/2017/1370"⟩, ⟨125, "DU/2017/2451"⟩, ⟨125, "DU/2002/1270"⟩, ⟨156, "DU/2008/634"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2012/1065"⟩, ⟨52, "DU/2017/2077"⟩, ⟨96, "DU/2017/2137"⟩, ⟨125, "DU/2017/1369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1381
