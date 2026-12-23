import PlLaw.Ext

/-! DU/2017/1774: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1774
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/439" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2016/1068" => .uchylony
  | "DU/2016/1638" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2173" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1158" => .uchylony
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/949" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨2, "DU/2017/949"⟩, ⟨3, "DU/2017/1452"⟩, ⟨3, "DU/2010/618"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2016/2260"⟩, ⟨4, "DU/2011/654"⟩, ⟨5, "DU/2004/2135"⟩, ⟨6, "DU/2011/654"⟩, ⟨9, "DU/2004/2135"⟩, ⟨10, "DU/2004/2135"⟩, ⟨14, "DU/2011/654"⟩, ⟨16, "DU/2004/2135"⟩, ⟨22, "DU/2017/60"⟩, ⟨22, "DU/1995/439"⟩, ⟨43, "DU/2016/2173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2017/1158"⟩, ⟨4, "DU/2016/1638"⟩, ⟨5, "DU/2016/1793"⟩, ⟨22, "DU/2016/1068"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1774
