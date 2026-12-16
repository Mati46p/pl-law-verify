import PlLaw.Ext

/-! DU/1991/425: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_425
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/160" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1933" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨71, "DU/2017/59"⟩, ⟨101, "DU/2018/1668"⟩, ⟨138, "DU/2018/1668"⟩, ⟨142, "DU/2002/1204"⟩, ⟨147, "DU/1982/19"⟩, ⟨154, "DU/2011/1368"⟩, ⟨169, "DU/1982/19"⟩, ⟨170, "DU/1982/19"⟩, ⟨183, "DU/2015/1240"⟩, ⟨265, "DU/2005/114"⟩, ⟨266, "DU/1974/141"⟩, ⟨305, "DU/1982/19"⟩, ⟨318, "DU/1982/19"⟩, ⟨327, "DU/2023/1234"⟩, ⟨331, "DU/2016/64"⟩, ⟨338, "DU/2016/64"⟩, ⟨409, "DU/1982/19"⟩, ⟨477, "DU/1960/168"⟩, ⟨570, "DU/2006/1658"⟩, ⟨575, "DU/1993/211"⟩, ⟨758, "DU/1989/92"⟩, ⟨1249, "DU/2003/2255"⟩, ⟨1408, "DU/2025/620"⟩, ⟨1893, "DU/2011/814"⟩, ⟨1937, "DU/2004/593"⟩, ⟨1939, "DU/2003/2255"⟩, ⟨1941, "DU/2003/2255"⟩, ⟨1943, "DU/2003/2255"⟩, ⟨1947, "DU/2003/2255"⟩, ⟨1965, "DU/2003/2255"⟩, ⟨1993, "DU/2019/1818"⟩, ⟨2034, "DU/2003/873"⟩, ⟨2039, "DU/2003/873"⟩, ⟨2040, "DU/2003/873"⟩, ⟨2055, "DU/2016/1860"⟩, ⟨2064, "DU/2003/873"⟩, ⟨2110, "DU/2003/2255"⟩, ⟨2118, "DU/2017/2361"⟩, ⟨2128, "DU/2004/2135"⟩, ⟨2131, "DU/2006/1225"⟩, ⟨2132, "DU/2011/1240"⟩, ⟨2133, "DU/2011/1241"⟩, ⟨2146, "DU/2017/2361"⟩, ⟨2296, "DU/1997/553"⟩, ⟨2296, "DU/2005/1485"⟩, ⟨2307, "DU/2011/887"⟩, ⟨2315, "DU/1991/234"⟩, ⟨2393, "DU/2013/1650"⟩, ⟨2424, "DU/2004/593"⟩, ⟨2433, "DU/1982/19"⟩, ⟨2447, "DU/2016/1947"⟩, ⟨2461, "DU/2011/814"⟩, ⟨2469, "DU/2001/1148"⟩, ⟨2498, "DU/2024/1933"⟩, ⟨2507, "DU/2023/1234"⟩, ⟨2532, "DU/2025/620"⟩, ⟨2555, "DU/2004/2135"⟩, ⟨2559, "DU/2025/622"⟩, ⟨2566, "DU/2024/854"⟩, ⟨2581, "DU/2024/1473"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2494, "DU/1961/160"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_425
