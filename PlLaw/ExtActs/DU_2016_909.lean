import PlLaw.Ext

/-! DU/2016/909: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_909
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2012/1048" => .obowiazujacy
  | "DU/2013/270" => .obowiazujacy
  | "DU/2013/281" => .obowiazujacy
  | "DU/2014/1512" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2016/266" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2000/1321"⟩, ⟨16, "DU/2000/1321"⟩, ⟨17, "DU/2000/1321"⟩, ⟨19, "DU/2000/1321"⟩, ⟨21, "DU/2015/1505"⟩, ⟨21, "DU/2015/1893"⟩, ⟨21, "DU/2016/266"⟩, ⟨21, "DU/2001/18"⟩, ⟨41, "DU/2000/1321"⟩, ⟨44, "DU/2012/1048"⟩, ⟨576, "DU/2013/281"⟩, ⟨979, "DU/2013/270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2014/1512"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_909
