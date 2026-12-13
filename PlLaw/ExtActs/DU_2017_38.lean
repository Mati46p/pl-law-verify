import PlLaw.Ext

/-! DU/2017/38: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_38
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2013/170" => .uchylony
  | "DU/2014/1097" => .uchylony
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2014/598" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/965" => .uchylony
  | "DU/2016/1254" => .uchylony
  | "DU/2016/1379" => .uchylony
  | "DU/2016/1510" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1583" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1940" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2062" => .uchylony
  | "DU/2016/2103" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2149" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/277" => .uchylony
  | "DU/2016/291" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/645" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2016/887" => .uchylony
  | "DU/2016/930" => .uchylony
  | "DU/2016/963" => .uchylony
  | "DU/2017/2" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2036"⟩, ⟨0, "DU/2016/2260"⟩, ⟨0, "DU/2017/2"⟩, ⟨0, "DU/1998/1118"⟩, ⟨27, "DU/2017/2"⟩, ⟨27, "DU/1991/24"⟩, ⟨37, "DU/2016/2270"⟩, ⟨37, "DU/1994/214"⟩, ⟨38, "DU/1996/350"⟩, ⟨39, "DU/2016/615"⟩, ⟨39, "DU/2016/1948"⟩, ⟨39, "DU/1997/934"⟩, ⟨40, "DU/1998/887"⟩, ⟨52, "DU/2016/1948"⟩, ⟨52, "DU/2016/2103"⟩, ⟨52, "DU/2016/2261"⟩, ⟨52, "DU/2001/1070"⟩, ⟨60, "DU/2016/2103"⟩, ⟨60, "DU/2016/2261"⟩, ⟨63, "DU/2016/1583"⟩, ⟨63, "DU/2016/1948"⟩, ⟨63, "DU/2016/2174"⟩, ⟨63, "DU/2004/593"⟩, ⟨67, "DU/2014/598"⟩, ⟨67, "DU/2014/1682"⟩, ⟨67, "DU/2016/1940"⟩, ⟨67, "DU/2017/2"⟩, ⟨67, "DU/2004/1252"⟩, ⟨70, "DU/2008/1507"⟩, ⟨78, "DU/2015/1240"⟩, ⟨78, "DU/2016/615"⟩, ⟨78, "DU/2008/1656"⟩, ⟨79, "DU/2009/800"⟩, ⟨79, "DU/2011/398"⟩, ⟨79, "DU/2012/637"⟩, ⟨80, "DU/2012/637"⟩, ⟨81, "DU/2016/177"⟩, ⟨81, "DU/2016/1579"⟩, ⟨81, "DU/2016/2103"⟩, ⟨81, "DU/2016/2149"⟩, ⟨81, "DU/2016/2261"⟩, ⟨103, "DU/1982/19"⟩, ⟨111, "DU/2016/615"⟩, ⟨111, "DU/2016/1948"⟩, ⟨111, "DU/1997/934"⟩, ⟨127, "DU/2016/2138"⟩, ⟨127, "DU/2016/2255"⟩, ⟨127, "DU/1974/141"⟩, ⟨129, "DU/1974/141"⟩, ⟨130, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/887"⟩, ⟨27, "DU/2016/277"⟩, ⟨37, "DU/2016/708"⟩, ⟨38, "DU/2016/1510"⟩, ⟨39, "DU/2016/291"⟩, ⟨40, "DU/2016/963"⟩, ⟨52, "DU/2016/2062"⟩, ⟨60, "DU/2016/1254"⟩, ⟨60, "DU/2002/2052"⟩, ⟨63, "DU/2016/930"⟩, ⟨66, "DU/2016/645"⟩, ⟨66, "DU/2004/1001"⟩, ⟨67, "DU/2013/170"⟩, ⟨70, "DU/2014/1097"⟩, ⟨78, "DU/2015/965"⟩, ⟨103, "DU/2016/1379"⟩, ⟨111, "DU/2016/291"⟩, ⟨127, "DU/2016/1666"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_38
