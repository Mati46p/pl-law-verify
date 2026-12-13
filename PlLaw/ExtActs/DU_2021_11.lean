import PlLaw.Ext

/-! DU/2021/11: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_11
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1533" => .uchylony
  | "DU/2005/1241" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1380" => .uchylony
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2019/2133" => .uchylony
  | "DU/2019/2138" => .uchylony
  | "DU/2019/2162" => .uchylony
  | "DU/2019/2195" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1100" => .uchylony
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1465" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1575" => .uchylony
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1910" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/231" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/293" => .uchylony
  | "DU/2020/305" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/384" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/508" => .uchylony
  | "DU/2020/551" => .uchylony
  | "DU/2020/611" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/802" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1578"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/1964/296"⟩, ⟨1, "DU/2020/1492"⟩, ⟨1, "DU/2020/2320"⟩, ⟨1, "DU/1966/151"⟩, ⟨2, "DU/2020/1610"⟩, ⟨2, "DU/2020/2112"⟩, ⟨2, "DU/1990/462"⟩, ⟨3, "DU/2020/1492"⟩, ⟨3, "DU/2020/1565"⟩, ⟨3, "DU/2020/2122"⟩, ⟨3, "DU/2020/2123"⟩, ⟨3, "DU/2020/2320"⟩, ⟨3, "DU/1992/86"⟩, ⟨4, "DU/1994/388"⟩, ⟨5, "DU/2020/2127"⟩, ⟨5, "DU/2020/2320"⟩, ⟨5, "DU/1994/414"⟩, ⟨14, "DU/1985/60"⟩, ⟨69, "DU/1995/654"⟩, ⟨81, "DU/2017/1529"⟩, ⟨107, "DU/1996/32"⟩, ⟨115, "DU/1997/741"⟩, ⟨116, "DU/2020/2127"⟩, ⟨116, "DU/2001/27"⟩, ⟨120, "DU/2001/734"⟩, ⟨158, "DU/2001/733"⟩, ⟨172, "DU/2020/471"⟩, ⟨172, "DU/2020/782"⟩, ⟨172, "DU/2020/1086"⟩, ⟨172, "DU/2020/1378"⟩, ⟨172, "DU/2003/717"⟩, ⟨219, "DU/2008/1459"⟩, ⟨220, "DU/2020/471"⟩, ⟨220, "DU/2020/2380"⟩, ⟨220, "DU/2009/340"⟩, ⟨221, "DU/2020/284"⟩, ⟨221, "DU/2015/1322"⟩, ⟨222, "DU/2015/1925"⟩, ⟨223, "DU/2020/1086"⟩, ⟨223, "DU/2015/1777"⟩, ⟨226, "DU/2020/2127"⟩, ⟨226, "DU/2017/1529"⟩, ⟨272, "DU/2020/695"⟩, ⟨272, "DU/2020/1610"⟩, ⟨272, "DU/2020/2112"⟩, ⟨272, "DU/2020/2320"⟩, ⟨272, "DU/2018/138"⟩, ⟨273, "DU/2018/756"⟩, ⟨273, "DU/2019/1309"⟩, ⟨273, "DU/1964/93"⟩, ⟨274, "DU/2018/1540"⟩, ⟨299, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1575"⟩, ⟨1, "DU/2020/1427"⟩, ⟨2, "DU/2020/305"⟩, ⟨3, "DU/2020/1406"⟩, ⟨4, "DU/2020/1910"⟩, ⟨5, "DU/2020/1333"⟩, ⟨69, "DU/2019/2195"⟩, ⟨107, "DU/2019/2162"⟩, ⟨115, "DU/2020/1990"⟩, ⟨116, "DU/2020/1465"⟩, ⟨120, "DU/2019/2133"⟩, ⟨158, "DU/2020/611"⟩, ⟨172, "DU/2020/293"⟩, ⟨175, "DU/2020/508"⟩, ⟨220, "DU/2018/1380"⟩, ⟨221, "DU/2020/231"⟩, ⟨222, "DU/2019/2138"⟩, ⟨223, "DU/2020/802"⟩, ⟨226, "DU/2020/1100"⟩, ⟨272, "DU/2020/384"⟩, ⟨274, "DU/2020/551"⟩, ⟨299, "DU/2020/1842"⟩, ⟨368, "DU/2004/1533"⟩, ⟨368, "DU/2005/1241"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_11
