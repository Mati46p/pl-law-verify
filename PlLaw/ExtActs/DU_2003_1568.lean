import PlLaw.Ext

/-! DU/2003/1568: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1568
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1928/265" => .uchylony
  | "DU/1933/62" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1949/180" => .uchylony
  | "DU/1957/212" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/48" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1976/190" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/1150" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1591" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/224" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2022/2240" => .uchylony
  | "DU/2022/2393" => .obowiazujacy
  | "DU/2022/385" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2024/1081" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1130" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/647" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2003/1568"⟩, ⟨1, "DU/2023/951"⟩, ⟨2, "DU/2023/1688"⟩, ⟨3, "DU/2023/1904"⟩, ⟨3, "DU/2024/647"⟩, ⟨5, "DU/2023/1688"⟩, ⟨6, "DU/2023/1904"⟩, ⟨6, "DU/2024/647"⟩, ⟨11, "DU/1983/173"⟩, ⟨57, "DU/2022/2393"⟩, ⟨57, "DU/1997/539"⟩, ⟨87, "DU/1960/168"⟩, ⟨95, "DU/2019/1591"⟩, ⟨95, "DU/2017/1086"⟩, ⟨154, "DU/1976/190"⟩, ⟨154, "DU/1976/191"⟩, ⟨170, "DU/2024/834"⟩, ⟨170, "DU/2024/1089"⟩, ⟨170, "DU/2001/627"⟩, ⟨219, "DU/1997/553"⟩, ⟨222, "DU/2022/385"⟩, ⟨222, "DU/1997/24"⟩, ⟨223, "DU/1997/539"⟩, ⟨224, "DU/1983/173"⟩, ⟨251, "DU/2024/731"⟩, ⟨251, "DU/2024/1081"⟩, ⟨251, "DU/2019/1696"⟩, ⟨271, "DU/1964/93"⟩, ⟨275, "DU/1964/93"⟩, ⟨350, "DU/2003/717"⟩, ⟨362, "DU/1960/168"⟩, ⟨363, "DU/1960/168"⟩, ⟨469, "DU/1997/740"⟩, ⟨612, "DU/2017/1086"⟩, ⟨658, "DU/2017/1086"⟩, ⟨664, "DU/2017/1086"⟩, ⟨694, "DU/1983/173"⟩, ⟨696, "DU/2017/1086"⟩, ⟨698, "DU/2017/1086"⟩, ⟨703, "DU/1983/173"⟩, ⟨751, "DU/1960/168"⟩, ⟨813, "DU/1957/212"⟩, ⟨813, "DU/1957/215"⟩, ⟨831, "DU/2011/1092"⟩, ⟨859, "DU/2024/834"⟩, ⟨859, "DU/2003/873"⟩, ⟨876, "DU/1964/296"⟩, ⟨978, "DU/1960/168"⟩, ⟨1029, "DU/2003/717"⟩, ⟨1042, "DU/2000/1268"⟩, ⟨1042, "DU/2002/253"⟩, ⟨1042, "DU/2003/717"⟩, ⟨1046, "DU/1933/599"⟩, ⟨1063, "DU/2000/1268"⟩, ⟨1063, "DU/2002/253"⟩, ⟨1063, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/840"⟩, ⟨11, "DU/2020/164"⟩, ⟨170, "DU/2024/54"⟩, ⟨219, "DU/2024/17"⟩, ⟨251, "DU/2022/2240"⟩, ⟨350, "DU/2024/1130"⟩, ⟨469, "DU/2021/1995"⟩, ⟨831, "DU/2020/224"⟩, ⟨859, "DU/2023/571"⟩, ⟨1042, "DU/1999/1150"⟩, ⟨1042, "DU/2002/984"⟩, ⟨1042, "DU/1962/48"⟩, ⟨1046, "DU/1928/265"⟩, ⟨1046, "DU/1933/62"⟩, ⟨1046, "DU/1934/976"⟩, ⟨1046, "DU/1949/180"⟩, ⟨1063, "DU/1999/1150"⟩, ⟨1063, "DU/2002/984"⟩, ⟨1063, "DU/1962/48"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1568
