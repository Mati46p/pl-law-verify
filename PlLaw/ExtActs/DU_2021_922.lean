import PlLaw.Ext

/-! DU/2021/922: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_922
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1590" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/163"⟩, ⟨1, "DU/2003/717"⟩, ⟨9, "DU/2008/1227"⟩, ⟨14, "DU/2009/700"⟩, ⟨74, "DU/1994/414"⟩, ⟨139, "DU/2015/1265"⟩, ⟨264, "DU/2018/1590"⟩, ⟨266, "DU/2019/630"⟩, ⟨393, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨265, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_922
