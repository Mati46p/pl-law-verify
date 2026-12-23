import PlLaw.Ext

/-! DU/2017/768: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_768
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1137" => .uchylony
  | "DU/2016/1289" => .uchylony
  | "DU/2016/1310" => .uchylony
  | "DU/2016/1318" => .uchylony
  | "DU/2016/1483" => .uchylony
  | "DU/2016/1636" => .uchylony
  | "DU/2016/1643" => .uchylony
  | "DU/2016/1749" => .uchylony
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1896" => .uchylony
  | "DU/2016/1897" => .uchylony
  | "DU/2016/1910" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/1988" => .uchylony
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2137" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/299" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/719" => .uchylony
  | "DU/2016/790" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/244" => .obowiazujacy
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/665" => .uchylony
  | "DU/2017/666" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/724" => .obowiazujacy
  | "DU/2017/85" => .obowiazujacy
  | "DU/2017/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2138"⟩, ⟨0, "DU/2017/244"⟩, ⟨0, "DU/1997/553"⟩, ⟨16, "DU/1964/296"⟩, ⟨17, "DU/1982/147"⟩, ⟨18, "DU/2016/1948"⟩, ⟨18, "DU/2016/1955"⟩, ⟨18, "DU/2017/60"⟩, ⟨18, "DU/2017/244"⟩, ⟨18, "DU/2017/708"⟩, ⟨18, "DU/1990/179"⟩, ⟨28, "DU/2016/1948"⟩, ⟨28, "DU/2016/1955"⟩, ⟨28, "DU/2017/60"⟩, ⟨28, "DU/2017/244"⟩, ⟨28, "DU/1990/462"⟩, ⟨29, "DU/2016/1948"⟩, ⟨29, "DU/2016/2138"⟩, ⟨29, "DU/2016/2261"⟩, ⟨29, "DU/2017/244"⟩, ⟨29, "DU/1997/555"⟩, ⟨57, "DU/2017/666"⟩, ⟨57, "DU/1997/557"⟩, ⟨65, "DU/2017/648"⟩, ⟨65, "DU/1997/926"⟩, ⟨66, "DU/2016/1948"⟩, ⟨66, "DU/2016/1997"⟩, ⟨66, "DU/2016/2260"⟩, ⟨66, "DU/2017/85"⟩, ⟨66, "DU/2017/724"⟩, ⟨66, "DU/1997/939"⟩, ⟨76, "DU/1999/930"⟩, ⟨83, "DU/2016/831"⟩, ⟨83, "DU/2016/904"⟩, ⟨83, "DU/2016/1948"⟩, ⟨83, "DU/2017/724"⟩, ⟨83, "DU/2000/1099"⟩, ⟨86, "DU/2016/615"⟩, ⟨86, "DU/2016/1948"⟩, ⟨89, "DU/2016/1948"⟩, ⟨89, "DU/2017/244"⟩, ⟨89, "DU/2001/1353"⟩, ⟨92, "DU/2016/1948"⟩, ⟨92, "DU/2016/1955"⟩, ⟨92, "DU/2017/60"⟩, ⟨92, "DU/2002/676"⟩, ⟨98, "DU/2016/1948"⟩, ⟨98, "DU/2016/2260"⟩, ⟨98, "DU/2017/724"⟩, ⟨98, "DU/2004/1546"⟩, ⟨101, "DU/2016/1948"⟩, ⟨101, "DU/2016/1997"⟩, ⟨101, "DU/2017/724"⟩, ⟨101, "DU/2005/1538"⟩, ⟨104, "DU/2017/724"⟩, ⟨104, "DU/2005/1537"⟩, ⟨107, "DU/2016/1948"⟩, ⟨107, "DU/2016/1955"⟩, ⟨107, "DU/2016/2255"⟩, ⟨107, "DU/2017/60"⟩, ⟨107, "DU/2017/244"⟩, ⟨107, "DU/2006/708"⟩, ⟨113, "DU/2016/1955"⟩, ⟨113, "DU/2016/2138"⟩, ⟨113, "DU/2006/709"⟩, ⟨114, "DU/2016/1948"⟩, ⟨114, "DU/2016/1997"⟩, ⟨114, "DU/2017/60"⟩, ⟨114, "DU/2017/85"⟩, ⟨114, "DU/2017/245"⟩, ⟨114, "DU/2012/855"⟩, ⟨117, "DU/2015/1844"⟩, ⟨117, "DU/2016/615"⟩, ⟨117, "DU/2016/1948"⟩, ⟨120, "DU/2016/1947"⟩, ⟨120, "DU/2016/2255"⟩, ⟨120, "DU/2017/88"⟩, ⟨120, "DU/2017/244"⟩, ⟨120, "DU/2017/379"⟩, ⟨120, "DU/2017/708"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1137"⟩, ⟨16, "DU/2016/1822"⟩, ⟨17, "DU/2016/790"⟩, ⟨18, "DU/2016/1782"⟩, ⟨28, "DU/2016/1643"⟩, ⟨29, "DU/2016/1749"⟩, ⟨57, "DU/2017/665"⟩, ⟨65, "DU/2017/201"⟩, ⟨66, "DU/2016/1988"⟩, ⟨76, "DU/2016/2137"⟩, ⟨83, "DU/2016/719"⟩, ⟨86, "DU/2016/299"⟩, ⟨86, "DU/2000/1216"⟩, ⟨89, "DU/2016/1483"⟩, ⟨92, "DU/2016/1897"⟩, ⟨98, "DU/2016/1896"⟩, ⟨101, "DU/2016/1636"⟩, ⟨104, "DU/2016/1289"⟩, ⟨107, "DU/2016/1310"⟩, ⟨113, "DU/2016/1318"⟩, ⟨114, "DU/2016/1910"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_768
