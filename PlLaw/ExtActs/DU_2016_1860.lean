import PlLaw.Ext

/-! DU/2016/1860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2004/2135"⟩, ⟨5, "DU/2004/2135"⟩, ⟨5, "DU/2011/887"⟩, ⟨19, "DU/2004/2135"⟩, ⟨33, "DU/2011/654"⟩, ⟨33, "DU/2004/2135"⟩, ⟨34, "DU/2004/2135"⟩, ⟨41, "DU/2011/887"⟩, ⟨47, "DU/2011/887"⟩, ⟨54, "DU/2024/1572"⟩, ⟨62, "DU/2003/2255"⟩, ⟨64, "DU/2003/2255"⟩, ⟨67, "DU/2003/2255"⟩, ⟨69, "DU/2003/2255"⟩, ⟨71, "DU/2004/593"⟩, ⟨79, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1860
