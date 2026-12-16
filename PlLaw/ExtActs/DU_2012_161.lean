import PlLaw.Ext

/-! DU/2012/161: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_161
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/44" => .uchylony
  | "DU/1951/25" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2025/622" => .obowiazujacy
  | "DU/2025/921" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2002/1270"⟩, ⟨26, "DU/1960/168"⟩, ⟨27, "DU/2015/1274"⟩, ⟨28, "DU/1960/168"⟩, ⟨29, "DU/1960/168"⟩, ⟨113, "DU/1960/168"⟩, ⟨131, "DU/1999/999"⟩, ⟨131, "DU/2017/59"⟩, ⟨132, "DU/2013/1650"⟩, ⟨154, "DU/1999/999"⟩, ⟨316, "DU/2013/1650"⟩, ⟨331, "DU/2025/921"⟩, ⟨332, "DU/2025/622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨170, "DU/1920/44"⟩, ⟨171, "DU/1951/25"⟩, ⟨172, "DU/1962/49"⟩, ⟨329, "DU/1962/49"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_161
