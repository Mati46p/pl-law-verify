import PlLaw.Ext

/-! DU/2020/2345: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2345
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/295" => .uchylony
  | "DU/2020/514" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/702" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1492"⟩, ⟨0, "DU/2020/1493"⟩, ⟨0, "DU/2020/1578"⟩, ⟨0, "DU/2020/1875"⟩, ⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2004/2135"⟩, ⟨25, "DU/2020/567"⟩, ⟨25, "DU/2020/1291"⟩, ⟨25, "DU/2020/1493"⟩, ⟨25, "DU/2020/2112"⟩, ⟨25, "DU/1997/152"⟩, ⟨32, "DU/2020/567"⟩, ⟨32, "DU/2020/1493"⟩, ⟨32, "DU/2020/2112"⟩, ⟨32, "DU/2011/654"⟩, ⟨33, "DU/2020/1493"⟩, ⟨33, "DU/2020/1875"⟩, ⟨33, "DU/2011/657"⟩, ⟨36, "DU/2020/1291"⟩, ⟨36, "DU/2020/1493"⟩, ⟨36, "DU/2020/2112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1398"⟩, ⟨25, "DU/2020/514"⟩, ⟨32, "DU/2020/295"⟩, ⟨33, "DU/2020/702"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2345
