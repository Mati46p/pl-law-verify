import PlLaw.Ext

/-! DU/2000/1118: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1118
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/49" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1998/1118"⟩, ⟨12, "DU/1960/168"⟩, ⟨13, "DU/2015/1274"⟩, ⟨26, "DU/1998/887"⟩, ⟨26, "DU/2004/2135"⟩, ⟨87, "DU/1974/141"⟩, ⟨106, "DU/1960/168"⟩, ⟨199, "DU/1960/168"⟩, ⟨219, "DU/2014/1741"⟩, ⟨228, "DU/2013/1650"⟩, ⟨229, "DU/2013/1650"⟩, ⟨230, "DU/2013/1650"⟩, ⟨238, "DU/2013/1650"⟩, ⟨249, "DU/2013/1650"⟩, ⟨327, "DU/2017/59"⟩, ⟨459, "DU/2004/2135"⟩, ⟨642, "DU/2001/733"⟩, ⟨643, "DU/2001/733"⟩, ⟨715, "DU/2025/620"⟩, ⟨789, "DU/2013/1650"⟩, ⟨790, "DU/2013/1650"⟩, ⟨832, "DU/2013/1650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨856, "DU/1962/49"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1118
