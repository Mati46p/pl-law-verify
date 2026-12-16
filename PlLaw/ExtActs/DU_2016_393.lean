import PlLaw.Ext

/-! DU/2016/393: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_393
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1716" => .uchylony
  | "DU/2015/2139" => .uchylony
  | "DU/2015/2164" => .uchylony
  | "DU/2015/469" => .uchylony
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1167" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1334" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1609" => .uchylony
  | "DU/2016/1638" => .uchylony
  | "DU/2016/1643" => .uchylony
  | "DU/2016/1727" => .uchylony
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1799" => .uchylony
  | "DU/2016/1817" => .uchylony
  | "DU/2016/1866" => .uchylony
  | "DU/2016/1868" => .uchylony
  | "DU/2016/187" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/198" => .uchylony
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/1985" => .obowiazujacy
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2016/2020" => .obowiazujacy
  | "DU/2016/2173" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/290" => .uchylony
  | "DU/2016/296" => .uchylony
  | "DU/2016/393" => .obowiazujacy
  | "DU/2016/446" => .uchylony
  | "DU/2016/552" => .uchylony
  | "DU/2016/603" => .uchylony
  | "DU/2016/605" => .uchylony
  | "DU/2016/672" => .uchylony
  | "DU/2016/778" => .uchylony
  | "DU/2016/814" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/922" => .uchylony
  | "DU/2016/960" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/128" => .uchylony
  | "DU/2017/191" => .obowiazujacy
  | "DU/2017/244" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/393"⟩, ⟨0, "DU/2016/904"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2016/904"⟩, ⟨21, "DU/2016/1250"⟩, ⟨21, "DU/2009/504"⟩, ⟨37, "DU/2016/1948"⟩, ⟨37, "DU/2016/1955"⟩, ⟨37, "DU/2017/60"⟩, ⟨37, "DU/2017/244"⟩, ⟨37, "DU/1990/179"⟩, ⟨39, "DU/2016/1948"⟩, ⟨39, "DU/1990/179"⟩, ⟨39, "DU/2010/1228"⟩, ⟨46, "DU/1990/179"⟩, ⟨58, "DU/2016/960"⟩, ⟨58, "DU/2017/60"⟩, ⟨58, "DU/1991/400"⟩, ⟨59, "DU/2016/1948"⟩, ⟨60, "DU/2016/1948"⟩, ⟨60, "DU/2016/1955"⟩, ⟨60, "DU/2017/60"⟩, ⟨60, "DU/2017/244"⟩, ⟨60, "DU/1990/462"⟩, ⟨61, "DU/2016/904"⟩, ⟨61, "DU/2016/960"⟩, ⟨61, "DU/2016/1250"⟩, ⟨61, "DU/2017/60"⟩, ⟨62, "DU/1990/179"⟩, ⟨66, "DU/2003/789"⟩, ⟨69, "DU/1990/179"⟩, ⟨78, "DU/2016/2020"⟩, ⟨78, "DU/2017/60"⟩, ⟨78, "DU/2016/904"⟩, ⟨78, "DU/2016/1361"⟩, ⟨78, "DU/2016/1948"⟩, ⟨78, "DU/2006/1410"⟩, ⟨78, "DU/2002/1112"⟩, ⟨93, "DU/2004/2135"⟩, ⟨96, "DU/2006/1410"⟩, ⟨97, "DU/2006/1410"⟩, ⟨98, "DU/2006/1410"⟩, ⟨102, "DU/2006/1410"⟩, ⟨103, "DU/2017/379"⟩, ⟨103, "DU/1997/602"⟩, ⟨115, "DU/2016/1948"⟩, ⟨115, "DU/2016/2260"⟩, ⟨115, "DU/2011/654"⟩, ⟨122, "DU/2006/1410"⟩, ⟨150, "DU/2011/654"⟩, ⟨150, "DU/2006/1410"⟩, ⟨160, "DU/2016/2003"⟩, ⟨160, "DU/2016/2173"⟩, ⟨160, "DU/2008/1570"⟩, ⟨162, "DU/2008/1570"⟩, ⟨176, "DU/2003/789"⟩, ⟨179, "DU/2016/1948"⟩, ⟨179, "DU/2016/1984"⟩, ⟨179, "DU/2016/2260"⟩, ⟨179, "DU/2017/60"⟩, ⟨179, "DU/2017/191"⟩, ⟨179, "DU/2009/1240"⟩, ⟨187, "DU/2002/1112"⟩, ⟨188, "DU/2002/1112"⟩, ⟨206, "DU/2016/961"⟩, ⟨206, "DU/2016/1165"⟩, ⟨206, "DU/2016/1250"⟩, ⟨206, "DU/2016/2255"⟩, ⟨206, "DU/1994/414"⟩, ⟨207, "DU/1994/414"⟩, ⟨210, "DU/1994/414"⟩, ⟨213, "DU/2016/904"⟩, ⟨213, "DU/2016/961"⟩, ⟨213, "DU/2016/1250"⟩, ⟨213, "DU/2016/1579"⟩, ⟨213, "DU/2003/717"⟩, ⟨215, "DU/1994/414"⟩, ⟨216, "DU/2001/627"⟩, ⟨223, "DU/2016/2260"⟩, ⟨231, "DU/2016/1579"⟩, ⟨231, "DU/2016/1948"⟩, ⟨231, "DU/1990/95"⟩, ⟨232, "DU/2016/1579"⟩, ⟨232, "DU/2016/1948"⟩, ⟨232, "DU/1998/578"⟩, ⟨235, "DU/2016/1948"⟩, ⟨235, "DU/2017/60"⟩, ⟨235, "DU/2003/873"⟩, ⟨235, "DU/2009/1240"⟩, ⟨244, "DU/2009/1240"⟩, ⟨247, "DU/2016/1334"⟩, ⟨247, "DU/2017/60"⟩, ⟨247, "DU/1997/884"⟩, ⟨253, "DU/2016/1985"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨21, "DU/2015/2139"⟩, ⟨37, "DU/2016/1782"⟩, ⟨39, "DU/2016/922"⟩, ⟨39, "DU/2016/1167"⟩, ⟨58, "DU/2016/603"⟩, ⟨59, "DU/2016/1799"⟩, ⟨59, "DU/2009/1323"⟩, ⟨60, "DU/2016/1643"⟩, ⟨61, "DU/2016/552"⟩, ⟨61, "DU/2001/298"⟩, ⟨66, "DU/2016/1727"⟩, ⟨78, "DU/2016/1868"⟩, ⟨78, "DU/2016/605"⟩, ⟨93, "DU/2016/1793"⟩, ⟨103, "DU/2017/128"⟩, ⟨115, "DU/2016/1638"⟩, ⟨160, "DU/2016/1866"⟩, ⟨179, "DU/2016/1870"⟩, ⟨194, "DU/2015/2164"⟩, ⟨194, "DU/2004/177"⟩, ⟨196, "DU/2004/177"⟩, ⟨202, "DU/2004/177"⟩, ⟨206, "DU/2016/290"⟩, ⟨213, "DU/2016/778"⟩, ⟨216, "DU/2016/672"⟩, ⟨223, "DU/2015/1716"⟩, ⟨223, "DU/2001/804"⟩, ⟨231, "DU/2016/446"⟩, ⟨232, "DU/2016/814"⟩, ⟨235, "DU/2016/1817"⟩, ⟨243, "DU/2015/469"⟩, ⟨243, "DU/2001/1229"⟩, ⟨247, "DU/2016/187"⟩, ⟨253, "DU/2016/198"⟩, ⟨253, "DU/2016/1609"⟩, ⟨253, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_393
