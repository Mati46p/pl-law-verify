import PlLaw.Ext

/-! DU/2017/85: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_85
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1138" => .uchylony
  | "DU/2016/1358" => .obowiazujacy
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1910" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1988" => .uchylony
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/623" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨5, "DU/2016/1358"⟩, ⟨5, "DU/2016/2261"⟩, ⟨18, "DU/2016/1948"⟩, ⟨18, "DU/2016/1997"⟩, ⟨18, "DU/2016/2260"⟩, ⟨18, "DU/1997/939"⟩, ⟨23, "DU/2005/1398"⟩, ⟨24, "DU/2016/1948"⟩, ⟨24, "DU/2016/1997"⟩, ⟨24, "DU/2017/60"⟩, ⟨24, "DU/2012/855"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1822"⟩, ⟨5, "DU/2016/1138"⟩, ⟨5, "DU/1997/882"⟩, ⟨18, "DU/2016/1988"⟩, ⟨23, "DU/2016/623"⟩, ⟨24, "DU/2016/1910"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_85
