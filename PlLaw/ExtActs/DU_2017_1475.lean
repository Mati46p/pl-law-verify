import PlLaw.Ext

/-! DU/2017/1475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1146"⟩, ⟨92, "DU/1964/296"⟩, ⟨95, "DU/1966/151"⟩, ⟨98, "DU/1998/576"⟩, ⟨101, "DU/1998/887"⟩, ⟨105, "DU/2000/580"⟩, ⟨108, "DU/2000/1158"⟩, ⟨119, "DU/2004/593"⟩, ⟨125, "DU/2006/1658"⟩, ⟨141, "DU/2009/206"⟩, ⟨142, "DU/2009/1240"⟩, ⟨168, "DU/2015/349"⟩, ⟨169, "DU/2015/378"⟩, ⟨181, "DU/2016/64"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨167, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1475
