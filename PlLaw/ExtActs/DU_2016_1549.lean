import PlLaw.Ext

/-! DU/2016/1549: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1549
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/68" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1368" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/2164" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2016/1001" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1113" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/380" => .uchylony
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2015/349"⟩, ⟨41, "DU/2008/1056"⟩, ⟨41, "DU/2008/1368"⟩, ⟨41, "DU/2016/1001"⟩, ⟨53, "DU/2016/831"⟩, ⟨53, "DU/2016/996"⟩, ⟨53, "DU/2016/1020"⟩, ⟨53, "DU/2016/1250"⟩, ⟨53, "DU/2016/1265"⟩, ⟨118, "DU/2016/1250"⟩, ⟨118, "DU/2012/1529"⟩, ⟨218, "DU/2016/585"⟩, ⟨218, "DU/1964/93"⟩, ⟨219, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2005/68"⟩, ⟨53, "DU/2015/2164"⟩, ⟨53, "DU/2004/177"⟩, ⟨55, "DU/2004/177"⟩, ⟨105, "DU/2004/177"⟩, ⟨118, "DU/2016/1113"⟩, ⟨192, "DU/2004/177"⟩, ⟨218, "DU/2016/380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1549
