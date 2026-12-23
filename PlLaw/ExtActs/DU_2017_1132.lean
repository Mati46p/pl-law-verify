import PlLaw.Ext

/-! DU/2017/1132: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1132
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2003/1503" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2016/1822" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2017/229" => .uchylony
  | "DU/2017/459" => .uchylony
  | "DU/2017/933" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2017/1089"⟩, ⟨3, "DU/2017/1132"⟩, ⟨3, "DU/2007/331"⟩, ⟨4, "DU/2007/331"⟩, ⟨8, "DU/2007/331"⟩, ⟨30, "DU/2017/933"⟩, ⟨30, "DU/2017/1132"⟩, ⟨30, "DU/1964/93"⟩, ⟨32, "DU/1964/93"⟩, ⟨37, "DU/1964/93"⟩, ⟨42, "DU/1964/93"⟩, ⟨109, "DU/1964/296"⟩, ⟨111, "DU/2017/933"⟩, ⟨111, "DU/1964/93"⟩, ⟨112, "DU/1993/211"⟩, ⟨115, "DU/2017/1089"⟩, ⟨115, "DU/2007/331"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2017/229"⟩, ⟨30, "DU/2017/459"⟩, ⟨109, "DU/2016/1822"⟩, ⟨111, "DU/2017/459"⟩, ⟨112, "DU/2003/1503"⟩, ⟨115, "DU/2017/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1132
