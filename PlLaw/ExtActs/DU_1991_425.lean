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
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨70, "DU/2017/59"⟩, ⟨100, "DU/2018/1668"⟩, ⟨133, "DU/2018/1668"⟩, ⟨137, "DU/2002/1204"⟩, ⟨142, "DU/1982/19"⟩, ⟨149, "DU/2011/1368"⟩, ⟨168, "DU/1982/19"⟩, ⟨169, "DU/1982/19"⟩, ⟨183, "DU/2015/1240"⟩, ⟨265, "DU/2005/114"⟩, ⟨266, "DU/1974/141"⟩, ⟨312, "DU/1982/19"⟩, ⟨323, "DU/1982/19"⟩, ⟨336, "DU/2023/1234"⟩, ⟨345, "DU/2016/64"⟩, ⟨351, "DU/2016/64"⟩, ⟨421, "DU/1982/19"⟩, ⟨489, "DU/1960/168"⟩, ⟨583, "DU/2006/1658"⟩, ⟨588, "DU/1993/211"⟩, ⟨770, "DU/1989/92"⟩, ⟨1274, "DU/2003/2255"⟩, ⟨1441, "DU/2025/620"⟩, ⟨1937, "DU/2011/814"⟩, ⟨1981, "DU/2004/593"⟩, ⟨1983, "DU/2003/2255"⟩, ⟨1985, "DU/2003/2255"⟩, ⟨1987, "DU/2003/2255"⟩, ⟨1991, "DU/2003/2255"⟩, ⟨2009, "DU/2003/2255"⟩, ⟨2037, "DU/2019/1818"⟩, ⟨2078, "DU/2003/873"⟩, ⟨2083, "DU/2003/873"⟩, ⟨2084, "DU/2003/873"⟩, ⟨2100, "DU/2016/1860"⟩, ⟨2108, "DU/2003/873"⟩, ⟨2154, "DU/2003/2255"⟩, ⟨2159, "DU/2017/2361"⟩, ⟨2162, "DU/2017/2361"⟩, ⟨2172, "DU/2004/2135"⟩, ⟨2175, "DU/2006/1225"⟩, ⟨2176, "DU/2011/1240"⟩, ⟨2177, "DU/2011/1241"⟩, ⟨2190, "DU/2017/2361"⟩, ⟨2202, "DU/2017/2361"⟩, ⟨2339, "DU/1997/553"⟩, ⟨2339, "DU/2005/1485"⟩, ⟨2350, "DU/2011/887"⟩, ⟨2359, "DU/1991/234"⟩, ⟨2439, "DU/2013/1650"⟩, ⟨2467, "DU/2004/593"⟩, ⟨2476, "DU/1982/19"⟩, ⟨2489, "DU/2016/1947"⟩, ⟨2520, "DU/2011/814"⟩, ⟨2521, "DU/2011/814"⟩, ⟨2529, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2562, "DU/1961/160"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_425
