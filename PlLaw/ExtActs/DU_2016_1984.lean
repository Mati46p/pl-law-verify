import PlLaw.Ext

/-! DU/2016/1984: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1984
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/273" => .uchylony
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1310" => .obowiazujacy
  | "DU/2015/1716" => .uchylony
  | "DU/2015/2273" => .uchylony
  | "DU/2015/2278" => .obowiazujacy
  | "DU/2015/464" => .uchylony
  | "DU/2015/775" => .uchylony
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1082" => .uchylony
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1251" => .uchylony
  | "DU/2016/1379" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1927" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/645" => .uchylony
  | "DU/2016/672" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2016/785" => .uchylony
  | "DU/2016/800" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1982/19"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/2016/1933"⟩, ⟨4, "DU/2016/1984"⟩, ⟨4, "DU/1994/163"⟩, ⟨5, "DU/2016/1579"⟩, ⟨5, "DU/2011/1039"⟩, ⟨14, "DU/1997/152"⟩, ⟨15, "DU/2011/1039"⟩, ⟨17, "DU/1994/36"⟩, ⟨18, "DU/1994/214"⟩, ⟨20, "DU/2016/831"⟩, ⟨20, "DU/2016/903"⟩, ⟨20, "DU/2016/1250"⟩, ⟨20, "DU/2016/1427"⟩, ⟨20, "DU/2016/1933"⟩, ⟨20, "DU/2015/2278"⟩, ⟨20, "DU/2016/266"⟩, ⟨20, "DU/2016/542"⟩, ⟨20, "DU/2001/627"⟩, ⟨20, "DU/2009/1070"⟩, ⟨23, "DU/2001/627"⟩, ⟨24, "DU/2016/266"⟩, ⟨24, "DU/2016/1165"⟩, ⟨24, "DU/2016/1948"⟩, ⟨24, "DU/2006/1199"⟩, ⟨28, "DU/2016/1948"⟩, ⟨28, "DU/2016/1984"⟩, ⟨28, "DU/2009/1240"⟩, ⟨30, "DU/2016/1579"⟩, ⟨30, "DU/2014/1863"⟩, ⟨31, "DU/2014/1863"⟩, ⟨32, "DU/2014/1863"⟩, ⟨38, "DU/2016/1984"⟩, ⟨38, "DU/2011/814"⟩, ⟨39, "DU/1994/163"⟩, ⟨40, "DU/1997/152"⟩, ⟨45, "DU/2016/1948"⟩, ⟨45, "DU/2009/1240"⟩, ⟨46, "DU/2011/814"⟩, ⟨51, "DU/2015/1310"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2016/1379"⟩, ⟨4, "DU/2016/1842"⟩, ⟨4, "DU/2016/800"⟩, ⟨4, "DU/2005/1365"⟩, ⟨5, "DU/2016/1251"⟩, ⟨14, "DU/2015/464"⟩, ⟨16, "DU/2016/645"⟩, ⟨16, "DU/2004/1001"⟩, ⟨17, "DU/2016/1037"⟩, ⟨17, "DU/2012/273"⟩, ⟨18, "DU/2016/708"⟩, ⟨20, "DU/2016/672"⟩, ⟨20, "DU/2015/2273"⟩, ⟨24, "DU/2015/775"⟩, ⟨28, "DU/2016/1870"⟩, ⟨30, "DU/2016/785"⟩, ⟨34, "DU/2015/1716"⟩, ⟨34, "DU/2001/804"⟩, ⟨38, "DU/2016/1927"⟩, ⟨39, "DU/2016/800"⟩, ⟨40, "DU/2015/464"⟩, ⟨44, "DU/2016/645"⟩, ⟨44, "DU/2004/1001"⟩, ⟨45, "DU/2016/1870"⟩, ⟨46, "DU/2016/1927"⟩, ⟨52, "DU/2016/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1984
