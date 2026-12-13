import PlLaw.Ext

/-! DU/2018/1499: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1499
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1221" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/2003" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1075" => .obowiazujacy
  | "DU/2018/1314" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/508" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨38, "DU/2018/1467"⟩, ⟨38, "DU/1964/296"⟩, ⟨43, "DU/2018/1356"⟩, ⟨43, "DU/1966/151"⟩, ⟨47, "DU/1997/939"⟩, ⟨48, "DU/2017/2491"⟩, ⟨48, "DU/2018/62"⟩, ⟨48, "DU/2018/86"⟩, ⟨48, "DU/2018/650"⟩, ⟨48, "DU/2004/535"⟩, ⟨55, "DU/2012/855"⟩, ⟨56, "DU/2018/650"⟩, ⟨56, "DU/2018/723"⟩, ⟨56, "DU/2018/1000"⟩, ⟨56, "DU/2018/1039"⟩, ⟨56, "DU/2016/1947"⟩, ⟨57, "DU/2017/648"⟩, ⟨57, "DU/2018/723"⟩, ⟨58, "DU/2018/62"⟩, ⟨58, "DU/2018/1075"⟩, ⟨59, "DU/2018/723"⟩, ⟨59, "DU/2018/1075"⟩, ⟨60, "DU/2018/646"⟩, ⟨78, "DU/2011/1175"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/800"⟩, ⟨38, "DU/2018/1360"⟩, ⟨43, "DU/2018/1314"⟩, ⟨47, "DU/2017/1876"⟩, ⟨48, "DU/2017/1221"⟩, ⟨55, "DU/2017/2065"⟩, ⟨56, "DU/2018/508"⟩, ⟨60, "DU/2004/1807"⟩, ⟨61, "DU/2004/1807"⟩, ⟨78, "DU/2017/2003"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1499
