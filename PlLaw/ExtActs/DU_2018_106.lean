import PlLaw.Ext

/-! DU/2018/106: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_106
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1167" => .uchylony
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/1007" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1120" => .uchylony
  | "DU/2017/1127" => .uchylony
  | "DU/2017/1170" => .uchylony
  | "DU/2017/1204" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1481" => .uchylony
  | "DU/2017/1567" => .obowiazujacy
  | "DU/2017/1768" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1839" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/1889" => .uchylony
  | "DU/2017/1904" => .uchylony
  | "DU/2017/1907" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2102" => .obowiazujacy
  | "DU/2017/2142" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2365" => .uchylony
  | "DU/2017/2405" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/678" => .uchylony
  | "DU/2017/869" => .uchylony
  | "DU/2017/935" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | "DU/2017/985" => .uchylony
  | "DU/2018/23" => .uchylony
  | "DU/2018/3" => .obowiazujacy
  | "DU/2018/4" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/56" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/79" => .obowiazujacy
  | "DU/2018/8" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/491"⟩, ⟨7, "DU/1982/147"⟩, ⟨10, "DU/2017/2203"⟩, ⟨10, "DU/1982/214"⟩, ⟨11, "DU/2017/2405"⟩, ⟨11, "DU/1990/179"⟩, ⟨76, "DU/2017/2405"⟩, ⟨76, "DU/1990/462"⟩, ⟨139, "DU/1991/350"⟩, ⟨140, "DU/2017/1321"⟩, ⟨140, "DU/2017/1567"⟩, ⟨140, "DU/1991/400"⟩, ⟨144, "DU/2010/618"⟩, ⟨151, "DU/2017/2491"⟩, ⟨151, "DU/1995/702"⟩, ⟨152, "DU/2017/2405"⟩, ⟨152, "DU/2018/5"⟩, ⟨152, "DU/1997/555"⟩, ⟨153, "DU/2017/1926"⟩, ⟨153, "DU/2018/79"⟩, ⟨153, "DU/1997/602"⟩, ⟨156, "DU/1997/926"⟩, ⟨159, "DU/2017/2361"⟩, ⟨159, "DU/2017/2491"⟩, ⟨159, "DU/2018/62"⟩, ⟨159, "DU/1997/939"⟩, ⟨160, "DU/1998/887"⟩, ⟨163, "DU/1999/549"⟩, ⟨164, "DU/2017/1089"⟩, ⟨164, "DU/2017/2491"⟩, ⟨164, "DU/2000/1099"⟩, ⟨165, "DU/2017/1475"⟩, ⟨165, "DU/2000/580"⟩, ⟨166, "DU/2017/1321"⟩, ⟨166, "DU/2017/2405"⟩, ⟨178, "DU/2018/3"⟩, ⟨178, "DU/2018/5"⟩, ⟨178, "DU/2001/1070"⟩, ⟨179, "DU/2004/1546"⟩, ⟨180, "DU/2017/2201"⟩, ⟨181, "DU/2017/2486"⟩, ⟨181, "DU/2017/2491"⟩, ⟨181, "DU/2005/1538"⟩, ⟨182, "DU/2017/2203"⟩, ⟨182, "DU/2008/1505"⟩, ⟨183, "DU/2017/2486"⟩, ⟨183, "DU/2017/2491"⟩, ⟨183, "DU/2018/62"⟩, ⟨183, "DU/2012/855"⟩, ⟨184, "DU/2016/1948"⟩, ⟨184, "DU/2017/935"⟩, ⟨184, "DU/2010/1228"⟩, ⟨187, "DU/2011/1371"⟩, ⟨187, "DU/2013/1650"⟩, ⟨187, "DU/2014/1199"⟩, ⟨187, "DU/2016/1948"⟩, ⟨188, "DU/2012/1529"⟩, ⟨189, "DU/2013/628"⟩, ⟨192, "DU/2014/616"⟩, ⟨192, "DU/2014/1199"⟩, ⟨192, "DU/2017/1321"⟩, ⟨197, "DU/2017/1089"⟩, ⟨197, "DU/2017/1926"⟩, ⟨197, "DU/2017/2102"⟩, ⟨197, "DU/2017/2486"⟩, ⟨197, "DU/2018/8"⟩, ⟨197, "DU/2015/1844"⟩, ⟨198, "DU/2016/862"⟩, ⟨198, "DU/2016/1948"⟩, ⟨199, "DU/2016/1947"⟩, ⟨216, "DU/2016/2138"⟩, ⟨216, "DU/2016/2255"⟩, ⟨216, "DU/2017/60"⟩, ⟨216, "DU/2017/962"⟩, ⟨216, "DU/2018/4"⟩, ⟨216, "DU/1974/141"⟩, ⟨222, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2017/1007"⟩, ⟨10, "DU/2017/2142"⟩, ⟨11, "DU/2017/2067"⟩, ⟨76, "DU/2017/2365"⟩, ⟨139, "DU/2016/2032"⟩, ⟨140, "DU/2017/1204"⟩, ⟨144, "DU/1985/170"⟩, ⟨146, "DU/1990/385"⟩, ⟨146, "DU/2005/1365"⟩, ⟨151, "DU/2017/869"⟩, ⟨152, "DU/2017/1904"⟩, ⟨153, "DU/2017/1260"⟩, ⟨156, "DU/2017/201"⟩, ⟨159, "DU/2017/1876"⟩, ⟨160, "DU/2017/1778"⟩, ⟨163, "DU/2017/1839"⟩, ⟨164, "DU/2017/1127"⟩, ⟨165, "DU/2017/678"⟩, ⟨166, "DU/2017/985"⟩, ⟨166, "DU/2001/298"⟩, ⟨178, "DU/2018/23"⟩, ⟨179, "DU/2018/56"⟩, ⟨180, "DU/2017/1907"⟩, ⟨180, "DU/2004/1800"⟩, ⟨181, "DU/2017/1768"⟩, ⟨182, "DU/2017/1889"⟩, ⟨183, "DU/2017/2065"⟩, ⟨184, "DU/2016/1167"⟩, ⟨188, "DU/2017/1481"⟩, ⟨189, "DU/2017/1120"⟩, ⟨197, "DU/2017/1170"⟩, ⟨216, "DU/2016/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_106
