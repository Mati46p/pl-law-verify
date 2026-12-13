import PlLaw.Ext

/-! DU/2018/1515: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1515
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/1318" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1844" => .uchylony
  | "DU/2017/1845" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/123" => .uchylony
  | "DU/2018/1375" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/617" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/697"⟩, ⟨0, "DU/2011/657"⟩, ⟨59, "DU/2018/650"⟩, ⟨59, "DU/2018/697"⟩, ⟨59, "DU/1997/152"⟩, ⟨62, "DU/2018/650"⟩, ⟨62, "DU/2018/697"⟩, ⟨62, "DU/2018/1039"⟩, ⟨62, "DU/2018/1375"⟩, ⟨62, "DU/2001/1381"⟩, ⟨70, "DU/2004/2135"⟩, ⟨79, "DU/2017/1524"⟩, ⟨79, "DU/2018/1115"⟩, ⟨79, "DU/2009/417"⟩, ⟨86, "DU/2018/650"⟩, ⟨86, "DU/2018/697"⟩, ⟨86, "DU/2011/696"⟩, ⟨101, "DU/2018/650"⟩, ⟨101, "DU/2018/1000"⟩, ⟨101, "DU/2011/1039"⟩, ⟨102, "DU/2018/1375"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1845"⟩, ⟨59, "DU/2018/617"⟩, ⟨62, "DU/2017/2211"⟩, ⟨70, "DU/2018/1510"⟩, ⟨79, "DU/2017/1318"⟩, ⟨86, "DU/2017/1844"⟩, ⟨101, "DU/2018/123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1515
