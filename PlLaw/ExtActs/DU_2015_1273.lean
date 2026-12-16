import PlLaw.Ext

/-! DU/2015/1273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨22, "DU/2011/151"⟩, ⟨41, "DU/2011/151"⟩, ⟨43, "DU/1997/776"⟩, ⟨43, "DU/1997/602"⟩, ⟨44, "DU/2001/1371"⟩, ⟨47, "DU/1997/602"⟩, ⟨49, "DU/2003/1152"⟩, ⟨65, "DU/2011/151"⟩, ⟨78, "DU/2011/1367"⟩, ⟨79, "DU/2013/1446"⟩, ⟨104, "DU/2021/1997"⟩, ⟨175, "DU/1997/776"⟩, ⟨175, "DU/2013/1446"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨175, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1273
