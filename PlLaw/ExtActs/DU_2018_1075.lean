import PlLaw.Ext

/-! DU/2018/1075: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1075
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2017/1049" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/2003" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2270" => .uchylony
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/145" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/621" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | "DU/2018/864" => .obowiazujacy
  | "DU/2018/993" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/62"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/723"⟩, ⟨0, "DU/2018/864"⟩, ⟨0, "DU/2018/1000"⟩, ⟨0, "DU/2011/1175"⟩, ⟨245, "DU/2018/650"⟩, ⟨245, "DU/2018/723"⟩, ⟨245, "DU/2018/771"⟩, ⟨245, "DU/2018/1000"⟩, ⟨245, "DU/2018/1039"⟩, ⟨245, "DU/1997/926"⟩, ⟨248, "DU/1997/939"⟩, ⟨249, "DU/2018/650"⟩, ⟨250, "DU/2018/650"⟩, ⟨250, "DU/2001/1351"⟩, ⟨251, "DU/2018/650"⟩, ⟨251, "DU/2018/685"⟩, ⟨251, "DU/2006/1119"⟩, ⟨258, "DU/2012/855"⟩, ⟨259, "DU/2011/715"⟩, ⟨260, "DU/2017/2486"⟩, ⟨260, "DU/2015/1348"⟩, ⟨266, "DU/2018/62"⟩, ⟨269, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2003"⟩, ⟨245, "DU/2018/800"⟩, ⟨248, "DU/2017/1876"⟩, ⟨249, "DU/2017/1049"⟩, ⟨249, "DU/2000/1216"⟩, ⟨250, "DU/2018/145"⟩, ⟨251, "DU/2018/621"⟩, ⟨258, "DU/2017/2065"⟩, ⟨259, "DU/2018/993"⟩, ⟨260, "DU/2017/2270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1075
