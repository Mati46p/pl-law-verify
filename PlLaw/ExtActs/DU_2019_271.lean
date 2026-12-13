import PlLaw.Ext

/-! DU/2019/271: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_271
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2012/392" => .uchylony
  | "DU/2015/1064" => .uchylony
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1669"⟩, ⟨0, "DU/1996/492"⟩, ⟨1, "DU/1991/350"⟩, ⟨2, "DU/2018/1693"⟩, ⟨2, "DU/2018/2192"⟩, ⟨2, "DU/2018/2245"⟩, ⟨2, "DU/2018/2354"⟩, ⟨2, "DU/2018/2529"⟩, ⟨2, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/392"⟩, ⟨0, "DU/2015/1064"⟩, ⟨1, "DU/2018/1509"⟩, ⟨2, "DU/2018/1508"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_271
