import PlLaw.Ext

/-! DU/2000/1037: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1037
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1934/503" => .uchylony
  | "DU/1945/224" => .uchylony
  | "DU/1946/197" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1946/329" => .uchylony
  | "DU/1947/20" => .obowiazujacy
  | "DU/1950/312" => .uchylony
  | "DU/1961/319" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1988/326" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/2244" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2554" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/217" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/285" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/753" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/1037"⟩, ⟨1, "DU/2022/1488"⟩, ⟨2, "DU/2022/2280"⟩, ⟨3, "DU/2022/2436"⟩, ⟨4, "DU/2023/739"⟩, ⟨5, "DU/2023/825"⟩, ⟨6, "DU/2023/1705"⟩, ⟨8, "DU/2022/1488"⟩, ⟨9, "DU/2022/2280"⟩, ⟨10, "DU/2022/2436"⟩, ⟨11, "DU/2023/825"⟩, ⟨12, "DU/2023/1705"⟩, ⟨18, "DU/1964/93"⟩, ⟨55, "DU/2023/1860"⟩, ⟨55, "DU/2020/2320"⟩, ⟨70, "DU/2001/1070"⟩, ⟨82, "DU/2023/295"⟩, ⟨82, "DU/2023/1598"⟩, ⟨82, "DU/1994/591"⟩, ⟨107, "DU/1997/553"⟩, ⟨193, "DU/1964/296"⟩, ⟨201, "DU/2023/825"⟩, ⟨201, "DU/2023/1705"⟩, ⟨201, "DU/2023/1723"⟩, ⟨201, "DU/2023/1843"⟩, ⟨201, "DU/2006/1119"⟩, ⟨235, "DU/1964/93"⟩, ⟨1140, "DU/1964/296"⟩, ⟨1298, "DU/1964/296"⟩, ⟨1434, "DU/2023/825"⟩, ⟨1434, "DU/2023/1723"⟩, ⟨1434, "DU/2005/1538"⟩, ⟨1459, "DU/1966/151"⟩, ⟨1459, "DU/1964/296"⟩, ⟨1929, "DU/1964/296"⟩, ⟨2013, "DU/1994/591"⟩, ⟨2097, "DU/2005/1538"⟩, ⟨2119, "DU/2005/1538"⟩, ⟨2122, "DU/1966/151"⟩, ⟨2122, "DU/1964/296"⟩, ⟨2136, "DU/2005/1538"⟩, ⟨2140, "DU/2005/1538"⟩, ⟨2164, "DU/2005/1538"⟩, ⟨2169, "DU/2005/1538"⟩, ⟨2170, "DU/2005/1538"⟩, ⟨2175, "DU/2005/1538"⟩, ⟨2176, "DU/2005/1538"⟩, ⟨2178, "DU/2005/1538"⟩, ⟨2180, "DU/2005/1538"⟩, ⟨2240, "DU/2005/1538"⟩, ⟨2571, "DU/2023/825"⟩, ⟨2571, "DU/2023/1723"⟩, ⟨2571, "DU/2005/1539"⟩, ⟨2632, "DU/2012/1529"⟩, ⟨2672, "DU/2005/1538"⟩, ⟨2682, "DU/2005/1538"⟩, ⟨2684, "DU/2005/1538"⟩, ⟨2696, "DU/2005/1538"⟩, ⟨2731, "DU/2005/1538"⟩, ⟨2818, "DU/1964/296"⟩, ⟨3029, "DU/2023/825"⟩, ⟨3029, "DU/2023/1723"⟩, ⟨3029, "DU/2015/238"⟩, ⟨3034, "DU/2015/238"⟩, ⟨3054, "DU/2005/1538"⟩, ⟨3055, "DU/2005/1538"⟩, ⟨3343, "DU/1994/591"⟩, ⟨3345, "DU/1994/591"⟩, ⟨3421, "DU/2005/1538"⟩, ⟨3432, "DU/1997/926"⟩, ⟨3689, "DU/1994/591"⟩, ⟨3696, "DU/1994/591"⟩, ⟨3763, "DU/2005/1538"⟩, ⟨3781, "DU/1997/926"⟩, ⟨3846, "DU/2023/641"⟩, ⟨3846, "DU/2023/803"⟩, ⟨3846, "DU/2023/1414"⟩, ⟨3846, "DU/2023/2029"⟩, ⟨3846, "DU/2018/646"⟩, ⟨3932, "DU/2005/1538"⟩, ⟨4038, "DU/2005/1538"⟩, ⟨4053, "DU/1997/926"⟩, ⟨4134, "DU/1994/591"⟩, ⟨4274, "DU/1964/94"⟩, ⟨4274, "DU/1994/591"⟩, ⟨4274, "DU/1995/478"⟩, ⟨4274, "DU/1997/554"⟩, ⟨4274, "DU/1997/769"⟩, ⟨4274, "DU/1997/770"⟩, ⟨4274, "DU/2000/702"⟩, ⟨4275, "DU/1947/20"⟩, ⟨4275, "DU/1964/94"⟩, ⟨4275, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1467"⟩, ⟨55, "DU/2023/285"⟩, ⟨70, "DU/2023/217"⟩, ⟨82, "DU/2023/120"⟩, ⟨107, "DU/2022/1138"⟩, ⟨201, "DU/2023/753"⟩, ⟨1434, "DU/2023/646"⟩, ⟨1434, "DU/2023/1941"⟩, ⟨1459, "DU/2023/2505"⟩, ⟨2571, "DU/2022/2554"⟩, ⟨2632, "DU/2023/1640"⟩, ⟨3029, "DU/2022/2244"⟩, ⟨3432, "DU/2023/2383"⟩, ⟨3846, "DU/2023/221"⟩, ⟨4274, "DU/1934/502"⟩, ⟨4274, "DU/1946/321"⟩, ⟨4274, "DU/1950/312"⟩, ⟨4274, "DU/1988/326"⟩, ⟨4274, "DU/1990/98"⟩, ⟨4274, "DU/1990/298"⟩, ⟨4274, "DU/1991/155"⟩, ⟨4274, "DU/1991/418"⟩, ⟨4274, "DU/1991/480"⟩, ⟨4274, "DU/1996/43"⟩, ⟨4274, "DU/1997/754"⟩, ⟨4274, "DU/1999/1178"⟩, ⟨4275, "DU/1934/503"⟩, ⟨4275, "DU/1945/224"⟩, ⟨4275, "DU/1946/197"⟩, ⟨4275, "DU/1946/329"⟩, ⟨4275, "DU/1961/319"⟩, ⟨4275, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1037
