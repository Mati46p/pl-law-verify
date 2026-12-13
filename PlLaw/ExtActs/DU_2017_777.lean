import PlLaw.Ext

/-! DU/2017/777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2016/1518" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1927" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/2001" => .obowiazujacy
  | "DU/2016/2046" => .uchylony
  | "DU/2016/2169" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/785" => .uchylony
  | "DU/2016/930" => .uchylony
  | "DU/2016/963" => .uchylony
  | "DU/2017/128" => .uchylony
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/489" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/379"⟩, ⟨0, "DU/1997/602"⟩, ⟨7, "DU/2016/1948"⟩, ⟨7, "DU/1997/776"⟩, ⟨10, "DU/1998/887"⟩, ⟨14, "DU/2016/1579"⟩, ⟨14, "DU/2017/60"⟩, ⟨14, "DU/2017/624"⟩, ⟨14, "DU/2003/2255"⟩, ⟨26, "DU/2004/593"⟩, ⟨31, "DU/2004/2135"⟩, ⟨32, "DU/2016/1933"⟩, ⟨32, "DU/2016/2169"⟩, ⟨32, "DU/2016/2260"⟩, ⟨32, "DU/2017/60"⟩, ⟨35, "DU/2017/624"⟩, ⟨35, "DU/2007/1378"⟩, ⟨45, "DU/2016/1984"⟩, ⟨45, "DU/2017/60"⟩, ⟨45, "DU/2011/814"⟩, ⟨46, "DU/2016/1579"⟩, ⟨46, "DU/2014/1863"⟩, ⟨65, "DU/2015/1273"⟩, ⟨65, "DU/2015/2183"⟩, ⟨65, "DU/2015/2281"⟩, ⟨65, "DU/2016/2001"⟩, ⟨65, "DU/2017/379"⟩, ⟨70, "DU/2016/195"⟩, ⟨70, "DU/2016/1579"⟩, ⟨70, "DU/2017/60"⟩, ⟨70, "DU/2017/245"⟩, ⟨70, "DU/2017/624"⟩, ⟨90, "DU/2011/814"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/128"⟩, ⟨7, "DU/2016/2046"⟩, ⟨10, "DU/2016/963"⟩, ⟨14, "DU/2016/1518"⟩, ⟨26, "DU/2016/930"⟩, ⟨31, "DU/2016/1793"⟩, ⟨32, "DU/2016/1842"⟩, ⟨32, "DU/2005/1365"⟩, ⟨35, "DU/2017/489"⟩, ⟨45, "DU/2016/1927"⟩, ⟨46, "DU/2016/785"⟩, ⟨65, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_777
