import PlLaw.Ext

/-! DU/2015/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/151" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/2131" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/633" => .uchylony
  | "DU/2023/875" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | "DU/2023/979" => .uchylony
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1087" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/1125" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/182" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/278" => .obowiazujacy
  | "DU/2024/320" => .uchylony
  | "DU/2024/530" => .uchylony
  | "DU/2024/545" => .uchylony
  | "DU/2024/555" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/697" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/82" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1265"⟩, ⟨1, "DU/2024/834"⟩, ⟨6, "DU/2024/834"⟩, ⟨6, "DU/2024/859"⟩, ⟨6, "DU/1997/348"⟩, ⟨6, "DU/2018/1089"⟩, ⟨8, "DU/2024/834"⟩, ⟨8, "DU/1994/414"⟩, ⟨8, "DU/1997/348"⟩, ⟨9, "DU/2023/1394"⟩, ⟨9, "DU/2023/1506"⟩, ⟨9, "DU/2023/1681"⟩, ⟨9, "DU/2024/834"⟩, ⟨9, "DU/2018/317"⟩, ⟨10, "DU/2023/1615"⟩, ⟨10, "DU/2023/1688"⟩, ⟨10, "DU/2023/1762"⟩, ⟨10, "DU/1989/163"⟩, ⟨11, "DU/1997/348"⟩, ⟨12, "DU/1997/348"⟩, ⟨13, "DU/1994/414"⟩, ⟨14, "DU/1994/414"⟩, ⟨15, "DU/1997/741"⟩, ⟨19, "DU/1997/348"⟩, ⟨20, "DU/2018/317"⟩, ⟨22, "DU/1997/741"⟩, ⟨23, "DU/2021/234"⟩, ⟨25, "DU/1997/348"⟩, ⟨27, "DU/1994/414"⟩, ⟨28, "DU/1994/414"⟩, ⟨29, "DU/2008/1227"⟩, ⟨30, "DU/1994/414"⟩, ⟨32, "DU/2024/18"⟩, ⟨32, "DU/2024/96"⟩, ⟨32, "DU/2018/9"⟩, ⟨32, "DU/2000/1037"⟩, ⟨40, "DU/1991/131"⟩, ⟨47, "DU/2008/1227"⟩, ⟨49, "DU/1997/741"⟩, ⟨64, "DU/2023/1688"⟩, ⟨64, "DU/2023/1692"⟩, ⟨64, "DU/2005/1399"⟩, ⟨65, "DU/1991/131"⟩, ⟨66, "DU/1991/131"⟩, ⟨66, "DU/2021/234"⟩, ⟨67, "DU/1991/131"⟩, ⟨68, "DU/1989/163"⟩, ⟨69, "DU/1991/131"⟩, ⟨71, "DU/1991/444"⟩, ⟨73, "DU/2023/951"⟩, ⟨73, "DU/2023/1688"⟩, ⟨73, "DU/2023/1904"⟩, ⟨73, "DU/2003/1568"⟩, ⟨74, "DU/2024/731"⟩, ⟨74, "DU/2003/789"⟩, ⟨76, "DU/2024/731"⟩, ⟨76, "DU/2002/1112"⟩, ⟨77, "DU/2023/1688"⟩, ⟨77, "DU/2023/1890"⟩, ⟨77, "DU/2024/1089"⟩, ⟨77, "DU/2004/880"⟩, ⟨78, "DU/2023/1688"⟩, ⟨78, "DU/2023/2029"⟩, ⟨78, "DU/2024/834"⟩, ⟨78, "DU/2011/981"⟩, ⟨79, "DU/2011/981"⟩, ⟨80, "DU/2024/1089"⟩, ⟨80, "DU/2017/1566"⟩, ⟨81, "DU/2024/82"⟩, ⟨81, "DU/1995/78"⟩, ⟨81, "DU/2017/1566"⟩, ⟨82, "DU/1985/60"⟩, ⟨83, "DU/2023/1796"⟩, ⟨83, "DU/1997/44"⟩, ⟨84, "DU/2021/234"⟩, ⟨85, "DU/1991/131"⟩, ⟨88, "DU/1985/60"⟩, ⟨116, "DU/2003/717"⟩, ⟨148, "DU/1991/131"⟩, ⟨149, "DU/2003/717"⟩, ⟨156, "DU/1960/168"⟩, ⟨157, "DU/1960/168"⟩, ⟨158, "DU/1960/168"⟩, ⟨174, "DU/2008/1227"⟩, ⟨176, "DU/2024/278"⟩, ⟨176, "DU/2003/717"⟩, ⟨176, "DU/2015/1777"⟩, ⟨188, "DU/2003/1568"⟩, ⟨189, "DU/2004/880"⟩, ⟨190, "DU/2004/880"⟩, ⟨193, "DU/1994/414"⟩, ⟨198, "DU/1994/414"⟩, ⟨199, "DU/1994/414"⟩, ⟨203, "DU/1994/414"⟩, ⟨208, "DU/2017/1566"⟩, ⟨211, "DU/2017/1566"⟩, ⟨212, "DU/2017/1566"⟩, ⟨220, "DU/2008/1227"⟩, ⟨231, "DU/2011/981"⟩, ⟨234, "DU/1994/414"⟩, ⟨238, "DU/2008/1227"⟩, ⟨263, "DU/2008/1227"⟩, ⟨266, "DU/1997/741"⟩, ⟨267, "DU/1997/348"⟩, ⟨271, "DU/1991/444"⟩, ⟨282, "DU/2018/1089"⟩, ⟨283, "DU/2023/2029"⟩, ⟨283, "DU/2009/340"⟩, ⟨289, "DU/1994/414"⟩, ⟨308, "DU/1997/741"⟩, ⟨317, "DU/1997/741"⟩, ⟨324, "DU/2017/1566"⟩, ⟨326, "DU/2017/1566"⟩, ⟨334, "DU/2017/1566"⟩, ⟨336, "DU/2017/1566"⟩, ⟨341, "DU/1997/741"⟩, ⟨344, "DU/1997/741"⟩, ⟨346, "DU/1960/168"⟩, ⟨347, "DU/1997/44"⟩, ⟨350, "DU/1997/741"⟩, ⟨356, "DU/1960/168"⟩, ⟨360, "DU/1960/168"⟩, ⟨373, "DU/2002/1270"⟩, ⟨378, "DU/2008/1227"⟩, ⟨379, "DU/2008/1227"⟩, ⟨380, "DU/2008/1227"⟩, ⟨383, "DU/1960/168"⟩, ⟨384, "DU/1960/168"⟩, ⟨385, "DU/1960/168"⟩, ⟨386, "DU/1960/168"⟩, ⟨389, "DU/2008/1227"⟩, ⟨395, "DU/1960/168"⟩, ⟨412, "DU/1997/348"⟩, ⟨414, "DU/1997/348"⟩, ⟨416, "DU/2003/717"⟩, ⟨418, "DU/2003/717"⟩, ⟨419, "DU/1960/168"⟩, ⟨420, "DU/1960/168"⟩, ⟨421, "DU/1997/741"⟩, ⟨422, "DU/1960/168"⟩, ⟨423, "DU/1960/168"⟩, ⟨424, "DU/1960/168"⟩, ⟨431, "DU/1997/741"⟩, ⟨432, "DU/1997/741"⟩, ⟨433, "DU/1997/741"⟩, ⟨435, "DU/1997/741"⟩, ⟨439, "DU/1997/741"⟩, ⟨441, "DU/1985/60"⟩, ⟨443, "DU/1994/414"⟩, ⟨447, "DU/1985/60"⟩, ⟨448, "DU/2009/1240"⟩, ⟨448, "DU/1985/60"⟩, ⟨449, "DU/1994/414"⟩, ⟨552, "DU/2001/18"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/555"⟩, ⟨6, "DU/2024/266"⟩, ⟨6, "DU/2024/545"⟩, ⟨8, "DU/2024/725"⟩, ⟨9, "DU/2023/875"⟩, ⟨9, "DU/2024/1006"⟩, ⟨10, "DU/2023/1752"⟩, ⟨15, "DU/2023/344"⟩, ⟨23, "DU/2024/182"⟩, ⟨29, "DU/2024/1112"⟩, ⟨32, "DU/2023/2131"⟩, ⟨40, "DU/2024/1125"⟩, ⟨64, "DU/2023/151"⟩, ⟨68, "DU/2023/977"⟩, ⟨71, "DU/2024/530"⟩, ⟨73, "DU/2022/840"⟩, ⟨74, "DU/2024/697"⟩, ⟨76, "DU/2023/2110"⟩, ⟨77, "DU/2023/1336"⟩, ⟨78, "DU/2023/633"⟩, ⟨80, "DU/2024/1087"⟩, ⟨82, "DU/2024/320"⟩, ⟨156, "DU/2024/572"⟩, ⟨283, "DU/2023/979"⟩, ⟨344, "DU/2024/1061"⟩, ⟨373, "DU/2024/935"⟩, ⟨448, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1265
