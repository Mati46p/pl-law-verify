import PlLaw.Ext

/-! DU/2017/949: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_949
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/1609" => .uchylony
  | "DU/2016/1927" => .uchylony
  | "DU/2016/1943" => .uchylony
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/198" => .uchylony
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/1985" => .obowiazujacy
  | "DU/2016/2169" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1984"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/777"⟩, ⟨0, "DU/2011/814"⟩, ⟨92, "DU/2016/1954"⟩, ⟨92, "DU/2016/1985"⟩, ⟨92, "DU/2016/2169"⟩, ⟨92, "DU/2017/60"⟩, ⟨92, "DU/1991/425"⟩, ⟨101, "DU/2016/1985"⟩, ⟨101, "DU/2017/730"⟩, ⟨104, "DU/2017/59"⟩, ⟨120, "DU/2017/60"⟩, ⟨146, "DU/2017/60"⟩, ⟨154, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1927"⟩, ⟨92, "DU/2016/1943"⟩, ⟨101, "DU/2016/198"⟩, ⟨101, "DU/2016/1609"⟩, ⟨101, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_949
