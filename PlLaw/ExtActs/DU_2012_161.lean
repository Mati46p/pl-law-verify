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
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2002/1270"⟩, ⟨26, "DU/1960/168"⟩, ⟨27, "DU/2015/1274"⟩, ⟨28, "DU/1960/168"⟩, ⟨30, "DU/1960/168"⟩, ⟨52, "DU/2000/1118"⟩, ⟨114, "DU/1960/168"⟩, ⟨132, "DU/1999/999"⟩, ⟨133, "DU/2017/59"⟩, ⟨134, "DU/2013/1650"⟩, ⟨156, "DU/1999/999"⟩, ⟨316, "DU/2013/1650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨172, "DU/1920/44"⟩, ⟨173, "DU/1951/25"⟩, ⟨174, "DU/1962/49"⟩, ⟨329, "DU/1962/49"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_161
