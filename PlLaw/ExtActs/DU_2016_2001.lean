import PlLaw.Ext

/-! DU/2016/2001: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2001
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2014/1589" => .obowiazujacy
  | "DU/2014/486" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2016/1241" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/627" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/904"⟩, ⟨0, "DU/2016/1241"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2011/151"⟩, ⟨14, "DU/2013/1446"⟩, ⟨14, "DU/2014/486"⟩, ⟨14, "DU/2014/1589"⟩, ⟨14, "DU/2015/1273"⟩, ⟨14, "DU/2015/2183"⟩, ⟨15, "DU/2014/970"⟩, ⟨15, "DU/2015/2183"⟩, ⟨16, "DU/2015/541"⟩, ⟨16, "DU/2015/2183"⟩, ⟨21, "DU/2015/1273"⟩, ⟨21, "DU/2015/2183"⟩, ⟨21, "DU/2015/2281"⟩, ⟨25, "DU/2015/2183"⟩, ⟨26, "DU/2015/2281"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/627"⟩, ⟨21, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2001
