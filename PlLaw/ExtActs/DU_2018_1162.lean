import PlLaw.Ext

/-! DU/2018/1162: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1162
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/39" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/646"⟩, ⟨7, "DU/1994/600"⟩, ⟨8, "DU/2006/1658"⟩, ⟨21, "DU/2016/2259"⟩, ⟨29, "DU/2006/1658"⟩, ⟨39, "DU/2017/59"⟩, ⟨45, "DU/2006/1658"⟩, ⟨49, "DU/2006/1658"⟩, ⟨85, "DU/1997/741"⟩, ⟨86, "DU/1997/741"⟩, ⟨92, "DU/1994/600"⟩, ⟨94, "DU/1994/600"⟩, ⟨152, "DU/1991/350"⟩, ⟨152, "DU/1992/86"⟩, ⟨153, "DU/1991/350"⟩, ⟨159, "DU/1960/168"⟩, ⟨160, "DU/2018/646"⟩, ⟨263, "DU/2018/1669"⟩, ⟨266, "DU/2025/39"⟩, ⟨267, "DU/1994/600"⟩, ⟨268, "DU/1992/86"⟩, ⟨269, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/2005/1365"⟩, ⟨62, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1162
