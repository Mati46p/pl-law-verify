import PlLaw.Ext

/-! DU/2011/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2017/1566"⟩, ⟨12, "DU/2017/1566"⟩, ⟨13, "DU/2017/1566"⟩, ⟨61, "DU/2006/1410"⟩, ⟨75, "DU/2006/1410"⟩, ⟨77, "DU/2006/1410"⟩, ⟨79, "DU/2006/1410"⟩, ⟨86, "DU/2006/1410"⟩, ⟨95, "DU/1991/351"⟩, ⟨126, "DU/2006/1410"⟩, ⟨127, "DU/2022/2705"⟩, ⟨145, "DU/1974/141"⟩, ⟨147, "DU/1997/553"⟩, ⟨158, "DU/2003/873"⟩, ⟨169, "DU/2003/873"⟩, ⟨223, "DU/2019/2019"⟩, ⟨239, "DU/1966/151"⟩, ⟨249, "DU/1966/151"⟩, ⟨251, "DU/1997/602"⟩, ⟨252, "DU/1997/602"⟩, ⟨253, "DU/1964/296"⟩, ⟨256, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1240
