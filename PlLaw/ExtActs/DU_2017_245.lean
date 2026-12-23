import PlLaw.Ext

/-! DU/2017/245: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_245
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1047" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1910" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/892" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/85" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/1997"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/85"⟩, ⟨0, "DU/2012/855"⟩, ⟨13, "DU/2016/2255"⟩, ⟨13, "DU/2017/61"⟩, ⟨13, "DU/1994/591"⟩, ⟨16, "DU/2016/1823"⟩, ⟨16, "DU/2015/1348"⟩, ⟨17, "DU/2016/195"⟩, ⟨17, "DU/2016/1579"⟩, ⟨17, "DU/2017/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1910"⟩, ⟨13, "DU/2016/1047"⟩, ⟨16, "DU/2016/892"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_245
