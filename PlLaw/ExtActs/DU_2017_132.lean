import PlLaw.Ext

/-! DU/2017/132: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_132
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2012/1138" => .uchylony
  | "DU/2012/987" => .uchylony
  | "DU/2013/1421" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2134" => .uchylony
  | "DU/2016/2249" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1421"⟩, ⟨0, "DU/2013/1650"⟩, ⟨0, "DU/2014/1863"⟩, ⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/1992/254"⟩, ⟨9, "DU/1997/24"⟩, ⟨13, "DU/2016/2249"⟩, ⟨13, "DU/2016/2260"⟩, ⟨13, "DU/2017/60"⟩, ⟨13, "DU/2004/880"⟩, ⟨14, "DU/2015/1274"⟩, ⟨14, "DU/2016/1579"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1138"⟩, ⟨9, "DU/2012/987"⟩, ⟨13, "DU/2016/2134"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_132
