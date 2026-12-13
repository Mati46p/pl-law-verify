import PlLaw.Ext

/-! DU/2018/2354: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2354
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1537" => .obowiazujacy
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2409" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/869" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1114" => .uchylony
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/165" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1916" => .uchylony
  | "DU/2018/1925" => .obowiazujacy
  | "DU/2018/1954" => .uchylony
  | "DU/2018/1958" => .uchylony
  | "DU/2018/2134" => .uchylony
  | "DU/2018/2162" => .uchylony
  | "DU/2018/2164" => .uchylony
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2220" => .uchylony
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/228" => .uchylony
  | "DU/2018/508" => .uchylony
  | "DU/2018/511" => .uchylony
  | "DU/2018/554" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1947"⟩, ⟨159, "DU/1982/147"⟩, ⟨160, "DU/1995/702"⟩, ⟨166, "DU/2018/1000"⟩, ⟨166, "DU/2018/1076"⟩, ⟨166, "DU/2018/1925"⟩, ⟨166, "DU/2018/2192"⟩, ⟨166, "DU/1997/776"⟩, ⟨167, "DU/1997/926"⟩, ⟨173, "DU/2018/2243"⟩, ⟨173, "DU/1997/939"⟩, ⟨176, "DU/2018/2192"⟩, ⟨176, "DU/2018/2193"⟩, ⟨176, "DU/2018/2227"⟩, ⟨176, "DU/1999/930"⟩, ⟨180, "DU/2001/44"⟩, ⟨181, "DU/2003/2255"⟩, ⟨182, "DU/2018/2193"⟩, ⟨182, "DU/2018/2215"⟩, ⟨182, "DU/2018/2244"⟩, ⟨182, "DU/2004/535"⟩, ⟨189, "DU/2018/1693"⟩, ⟨189, "DU/2018/2192"⟩, ⟨189, "DU/2018/2245"⟩, ⟨189, "DU/2004/593"⟩, ⟨190, "DU/2018/2245"⟩, ⟨191, "DU/2007/1170"⟩, ⟨192, "DU/2018/650"⟩, ⟨192, "DU/2018/1000"⟩, ⟨192, "DU/2018/1544"⟩, ⟨192, "DU/2018/1669"⟩, ⟨192, "DU/2007/1378"⟩, ⟨193, "DU/2009/11"⟩, ⟨194, "DU/2009/1240"⟩, ⟨195, "DU/2018/650"⟩, ⟨195, "DU/2018/723"⟩, ⟨195, "DU/2018/1629"⟩, ⟨195, "DU/2009/1540"⟩, ⟨203, "DU/2016/195"⟩, ⟨204, "DU/2016/1948"⟩, ⟨204, "DU/2016/2255"⟩, ⟨204, "DU/2017/379"⟩, ⟨204, "DU/2017/1537"⟩, ⟨204, "DU/2017/1926"⟩, ⟨204, "DU/2017/2409"⟩, ⟨211, "DU/2017/2409"⟩, ⟨215, "DU/2018/1039"⟩, ⟨229, "DU/2012/362"⟩, ⟨230, "DU/2009/11"⟩, ⟨237, "DU/2018/2192"⟩, ⟨237, "DU/2018/2193"⟩, ⟨237, "DU/2018/2227"⟩, ⟨237, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/508"⟩, ⟨159, "DU/2018/1916"⟩, ⟨160, "DU/2017/869"⟩, ⟨166, "DU/2018/511"⟩, ⟨167, "DU/2018/800"⟩, ⟨173, "DU/2018/2187"⟩, ⟨176, "DU/2018/1958"⟩, ⟨180, "DU/2018/2164"⟩, ⟨181, "DU/2018/2220"⟩, ⟨182, "DU/2018/2174"⟩, ⟨189, "DU/2018/1508"⟩, ⟨190, "DU/2018/1954"⟩, ⟨190, "DU/2004/1800"⟩, ⟨191, "DU/2018/2162"⟩, ⟨192, "DU/2018/554"⟩, ⟨193, "DU/2018/1114"⟩, ⟨194, "DU/2017/2077"⟩, ⟨195, "DU/2018/165"⟩, ⟨203, "DU/2018/2134"⟩, ⟨229, "DU/2018/228"⟩, ⟨230, "DU/2018/1114"⟩, ⟨237, "DU/2018/1958"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2354
