import PlLaw.Ext

/-! DU/1994/398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2015/1844"⟩, ⟨21, "DU/2015/1844"⟩, ⟨30, "DU/2015/1844"⟩, ⟨54, "DU/2015/1844"⟩, ⟨62, "DU/2019/1572"⟩, ⟨68, "DU/2015/1844"⟩, ⟨105, "DU/1994/591"⟩, ⟨110, "DU/1994/591"⟩, ⟨216, "DU/2006/1119"⟩, ⟨263, "DU/1964/93"⟩, ⟨267, "DU/2016/2259"⟩, ⟨268, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨264, "DU/2003/1151"⟩, ⟨265, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_398
