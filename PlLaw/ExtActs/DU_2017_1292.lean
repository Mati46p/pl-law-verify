import PlLaw.Ext

/-! DU/2017/1292: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1292
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1943" => .uchylony
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1985" => .obowiazujacy
  | "DU/2016/2169" => .obowiazujacy
  | "DU/2016/930" => .uchylony
  | "DU/2017/1065" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/697" => .uchylony
  | "DU/2017/949" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1954"⟩, ⟨0, "DU/2016/1985"⟩, ⟨0, "DU/2016/2169"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/949"⟩, ⟨0, "DU/1991/425"⟩, ⟨1, "DU/2004/593"⟩, ⟨47, "DU/2004/2135"⟩, ⟨48, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1943"⟩, ⟨1, "DU/2016/930"⟩, ⟨6, "DU/2017/1065"⟩, ⟨6, "DU/2004/1001"⟩, ⟨47, "DU/2016/1793"⟩, ⟨48, "DU/2017/697"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1292
