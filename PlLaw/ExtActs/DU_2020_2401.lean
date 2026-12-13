import PlLaw.Ext

/-! DU/2020/2401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2018/1942" => .obowiazujacy
  | "DU/2018/2130" => .obowiazujacy
  | "DU/2018/2383" => .obowiazujacy
  | "DU/2019/1096" => .obowiazujacy
  | "DU/2019/1251" => .uchylony
  | "DU/2019/1419" => .uchylony
  | "DU/2019/1905" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/952" => .uchylony
  | "DU/2019/965" => .uchylony
  | "DU/2019/999" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/2061" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2345" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/295" => .uchylony
  | "DU/2020/357" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/514" => .uchylony
  | "DU/2020/562" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/702" => .uchylony
  | "DU/2020/830" => .uchylony
  | "DU/2020/882" => .uchylony
  | "DU/2020/945" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/179"⟩, ⟨1, "DU/2020/567"⟩, ⟨1, "DU/2020/1291"⟩, ⟨1, "DU/2020/1493"⟩, ⟨1, "DU/2020/2112"⟩, ⟨1, "DU/2020/2345"⟩, ⟨1, "DU/1997/152"⟩, ⟨24, "DU/2004/2135"⟩, ⟨35, "DU/2020/2112"⟩, ⟨35, "DU/2006/1410"⟩, ⟨55, "DU/2020/2112"⟩, ⟨55, "DU/2008/1570"⟩, ⟨61, "DU/2020/1291"⟩, ⟨61, "DU/2020/2112"⟩, ⟨61, "DU/2009/1708"⟩, ⟨66, "DU/2020/567"⟩, ⟨66, "DU/2020/1493"⟩, ⟨66, "DU/2020/2112"⟩, ⟨66, "DU/2020/2345"⟩, ⟨66, "DU/2011/654"⟩, ⟨73, "DU/2020/1493"⟩, ⟨73, "DU/2020/1875"⟩, ⟨73, "DU/2020/2345"⟩, ⟨73, "DU/2011/657"⟩, ⟨81, "DU/2020/945"⟩, ⟨81, "DU/2020/1493"⟩, ⟨81, "DU/2020/1875"⟩, ⟨81, "DU/2011/696"⟩, ⟨95, "DU/2020/567"⟩, ⟨95, "DU/2020/945"⟩, ⟨95, "DU/2020/1493"⟩, ⟨95, "DU/2011/1039"⟩, ⟨100, "DU/2020/567"⟩, ⟨100, "DU/2020/1493"⟩, ⟨100, "DU/2015/1994"⟩, ⟨101, "DU/2017/1473"⟩, ⟨104, "DU/2018/1115"⟩, ⟨104, "DU/2018/1942"⟩, ⟨104, "DU/2018/2130"⟩, ⟨118, "DU/2018/1532"⟩, ⟨118, "DU/2018/2383"⟩, ⟨121, "DU/2019/399"⟩, ⟨121, "DU/2019/999"⟩, ⟨121, "DU/2019/1096"⟩, ⟨121, "DU/2019/1905"⟩, ⟨121, "DU/2020/1493"⟩, ⟨126, "DU/2020/374"⟩, ⟨129, "DU/2020/1291"⟩, ⟨129, "DU/2020/1493"⟩, ⟨129, "DU/2020/2112"⟩, ⟨129, "DU/2020/2345"⟩, ⟨133, "DU/2004/2135"⟩, ⟨134, "DU/2020/567"⟩, ⟨134, "DU/2020/945"⟩, ⟨134, "DU/2020/1493"⟩, ⟨134, "DU/2011/1039"⟩, ⟨135, "DU/2011/1039"⟩, ⟨138, "DU/2018/1532"⟩, ⟨138, "DU/2018/2383"⟩, ⟨140, "DU/2020/374"⟩, ⟨141, "DU/2020/374"⟩, ⟨142, "DU/2020/1493"⟩, ⟨146, "DU/2007/589"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1419"⟩, ⟨1, "DU/2020/514"⟩, ⟨23, "DU/2020/2061"⟩, ⟨23, "DU/2001/1083"⟩, ⟨24, "DU/2020/1398"⟩, ⟨35, "DU/2020/882"⟩, ⟨55, "DU/2020/1845"⟩, ⟨61, "DU/2019/965"⟩, ⟨66, "DU/2020/295"⟩, ⟨73, "DU/2020/702"⟩, ⟨81, "DU/2020/357"⟩, ⟨95, "DU/2020/562"⟩, ⟨100, "DU/2019/952"⟩, ⟨101, "DU/2020/830"⟩, ⟨104, "DU/2020/2400"⟩, ⟨126, "DU/2020/1842"⟩, ⟨133, "DU/2020/1398"⟩, ⟨134, "DU/2020/562"⟩, ⟨146, "DU/2019/1251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2401
