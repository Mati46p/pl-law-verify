import PlLaw.Ext

/-! DU/2018/1563: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1563
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | "DU/2016/1991" => .obowiazujacy
  | "DU/2016/566" => .obowiazujacy
  | "DU/2017/1405" => .uchylony
  | "DU/2017/2126" => .uchylony
  | "DU/2017/2205" => .uchylony
  | "DU/2018/1338" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/723"⟩, ⟨0, "DU/2011/981"⟩, ⟨117, "DU/2018/317"⟩, ⟨117, "DU/2018/1338"⟩, ⟨117, "DU/1991/131"⟩, ⟨120, "DU/2008/1227"⟩, ⟨123, "DU/2014/1133"⟩, ⟨123, "DU/2016/566"⟩, ⟨123, "DU/2016/1991"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2126"⟩, ⟨117, "DU/2017/2205"⟩, ⟨120, "DU/2017/1405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1563
