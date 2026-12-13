import PlLaw.Ext

/-! DU/2021/159: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_159
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1844" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/2325" => .uchylony
  | "DU/2019/293" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1639" => .obowiazujacy
  | "DU/2020/1777" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/1856" => .uchylony
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/2023" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2113" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2232" => .uchylony
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2020/2299" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2345" => .obowiazujacy
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/35" => .uchylony
  | "DU/2020/357" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/426" => .uchylony
  | "DU/2020/514" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/702" => .uchylony
  | "DU/2020/821" => .uchylony
  | "DU/2020/85" => .uchylony
  | "DU/2020/860" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/882" => .uchylony
  | "DU/2020/945" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨60, "DU/1997/152"⟩, ⟨61, "DU/1997/681"⟩, ⟨66, "DU/2020/568"⟩, ⟨66, "DU/2020/875"⟩, ⟨66, "DU/1997/776"⟩, ⟨78, "DU/2020/2299"⟩, ⟨78, "DU/2020/2320"⟩, ⟨78, "DU/2021/54"⟩, ⟨78, "DU/2002/1270"⟩, ⟨82, "DU/2020/2112"⟩, ⟨82, "DU/2020/2320"⟩, ⟨89, "DU/2004/2135"⟩, ⟨90, "DU/2020/2023"⟩, ⟨90, "DU/2020/2369"⟩, ⟨90, "DU/2006/1043"⟩, ⟨91, "DU/2020/2112"⟩, ⟨91, "DU/2020/2401"⟩, ⟨91, "DU/2006/1410"⟩, ⟨92, "DU/2007/590"⟩, ⟨93, "DU/2007/1170"⟩, ⟨94, "DU/2020/2112"⟩, ⟨94, "DU/2020/2401"⟩, ⟨94, "DU/2008/1570"⟩, ⟨97, "DU/2020/2112"⟩, ⟨97, "DU/2020/2113"⟩, ⟨98, "DU/2020/1493"⟩, ⟨98, "DU/2020/1875"⟩, ⟨98, "DU/2020/2345"⟩, ⟨98, "DU/2020/2401"⟩, ⟨98, "DU/2021/97"⟩, ⟨98, "DU/2011/657"⟩, ⟨108, "DU/2020/945"⟩, ⟨108, "DU/2020/1493"⟩, ⟨108, "DU/2020/1875"⟩, ⟨108, "DU/2020/2401"⟩, ⟨108, "DU/2011/696"⟩, ⟨109, "DU/2011/887"⟩, ⟨110, "DU/2020/2023"⟩, ⟨110, "DU/2020/2320"⟩, ⟨110, "DU/2020/2369"⟩, ⟨110, "DU/2013/1650"⟩, ⟨150, "DU/2015/1255"⟩, ⟨151, "DU/2020/374"⟩, ⟨151, "DU/2020/695"⟩, ⟨151, "DU/2020/875"⟩, ⟨151, "DU/2020/1086"⟩, ⟨151, "DU/2018/1668"⟩, ⟨156, "DU/2019/1655"⟩, ⟨156, "DU/2019/2020"⟩, ⟨156, "DU/2019/2217"⟩, ⟨156, "DU/2020/288"⟩, ⟨156, "DU/2020/2123"⟩, ⟨160, "DU/2020/695"⟩, ⟨168, "DU/2020/875"⟩, ⟨168, "DU/2020/1086"⟩, ⟨168, "DU/2020/2255"⟩, ⟨168, "DU/2020/2320"⟩, ⟨169, "DU/2020/1086"⟩, ⟨169, "DU/2020/1423"⟩, ⟨172, "DU/2020/1262"⟩, ⟨172, "DU/2020/1493"⟩, ⟨172, "DU/2020/1639"⟩, ⟨179, "DU/2020/2112"⟩, ⟨179, "DU/2020/2113"⟩, ⟨186, "DU/2020/875"⟩, ⟨186, "DU/2020/1086"⟩, ⟨186, "DU/2020/2255"⟩, ⟨186, "DU/2020/2320"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1842"⟩, ⟨60, "DU/2020/514"⟩, ⟨61, "DU/2020/1777"⟩, ⟨66, "DU/2020/426"⟩, ⟨78, "DU/2019/2325"⟩, ⟨82, "DU/2020/860"⟩, ⟨82, "DU/2003/1750"⟩, ⟨89, "DU/2020/1398"⟩, ⟨90, "DU/2019/293"⟩, ⟨91, "DU/2020/882"⟩, ⟨92, "DU/2020/1856"⟩, ⟨93, "DU/2019/1844"⟩, ⟨94, "DU/2020/1845"⟩, ⟨98, "DU/2020/702"⟩, ⟨108, "DU/2020/357"⟩, ⟨109, "DU/2020/821"⟩, ⟨110, "DU/2020/35"⟩, ⟨150, "DU/2020/2232"⟩, ⟨151, "DU/2020/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_159
