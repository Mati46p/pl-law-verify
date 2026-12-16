import PlLaw.Ext

/-! DU/2018/1540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1048" => .uchylony
  | "DU/2021/1697" => .uchylony
  | "DU/2021/223" => .obowiazujacy
  | "DU/2022/2540" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1351" => .uchylony
  | "DU/2023/1352" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1525" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/192" => .uchylony
  | "DU/2023/519" => .uchylony
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/725" => .obowiazujacy
  | "DU/2023/790" => .uchylony
  | "DU/2024/226" => .uchylony
  | "DU/2024/232" => .obowiazujacy
  | "DU/2024/278" => .obowiazujacy
  | "DU/2024/304" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/44" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1463"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/1540"⟩, ⟨1, "DU/2023/1463"⟩, ⟨5, "DU/2003/2255"⟩, ⟨8, "DU/2002/1922"⟩, ⟨13, "DU/2024/278"⟩, ⟨13, "DU/2015/1777"⟩, ⟨14, "DU/2015/1777"⟩, ⟨15, "DU/2023/1688"⟩, ⟨15, "DU/1994/388"⟩, ⟨23, "DU/2023/725"⟩, ⟨23, "DU/2001/733"⟩, ⟨25, "DU/2001/733"⟩, ⟨29, "DU/2003/2255"⟩, ⟨30, "DU/2003/2255"⟩, ⟨37, "DU/2023/547"⟩, ⟨37, "DU/2006/1043"⟩, ⟨38, "DU/2023/185"⟩, ⟨38, "DU/2023/547"⟩, ⟨38, "DU/2013/1650"⟩, ⟨40, "DU/2013/1650"⟩, ⟨45, "DU/2023/1114"⟩, ⟨45, "DU/2023/1463"⟩, ⟨45, "DU/2023/1693"⟩, ⟨45, "DU/1995/654"⟩, ⟨46, "DU/1995/654"⟩, ⟨64, "DU/2023/1429"⟩, ⟨64, "DU/2023/1672"⟩, ⟨64, "DU/1998/1118"⟩, ⟨75, "DU/2023/1059"⟩, ⟨75, "DU/2023/1414"⟩, ⟨75, "DU/1998/930"⟩, ⟨75, "DU/2003/2255"⟩, ⟨81, "DU/1995/654"⟩, ⟨83, "DU/1994/414"⟩, ⟨84, "DU/1994/414"⟩, ⟨99, "DU/2023/1525"⟩, ⟨99, "DU/2021/223"⟩, ⟨100, "DU/1995/654"⟩, ⟨114, "DU/1997/776"⟩, ⟨115, "DU/1997/776"⟩, ⟨116, "DU/2007/1280"⟩, ⟨126, "DU/1995/654"⟩, ⟨127, "DU/1995/654"⟩, ⟨178, "DU/2001/733"⟩, ⟨178, "DU/2006/1844"⟩, ⟨182, "DU/2001/733"⟩, ⟨208, "DU/2024/232"⟩, ⟨208, "DU/1991/350"⟩, ⟨211, "DU/1998/930"⟩, ⟨216, "DU/2003/2255"⟩, ⟨254, "DU/1998/1118"⟩, ⟨316, "DU/1995/654"⟩, ⟨323, "DU/2001/733"⟩, ⟨336, "DU/2002/1922"⟩, ⟨338, "DU/2002/1922"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1351"⟩, ⟨5, "DU/2024/323"⟩, ⟨8, "DU/2023/1352"⟩, ⟨15, "DU/2021/1048"⟩, ⟨37, "DU/2021/1697"⟩, ⟨38, "DU/2023/519"⟩, ⟨45, "DU/2023/790"⟩, ⟨64, "DU/2023/1251"⟩, ⟨75, "DU/2022/2540"⟩, ⟨83, "DU/2023/682"⟩, ⟨114, "DU/2024/44"⟩, ⟨116, "DU/2023/192"⟩, ⟨178, "DU/2024/304"⟩, ⟨208, "DU/2024/226"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1540
