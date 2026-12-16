import PlLaw.Ext

/-! DU/2009/157: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_157
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1410" => .uchylony
  | "DU/2005/2204" => .uchylony
  | "DU/2007/433" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2018/1443" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/577" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1170" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1509" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1366" => .uchylony
  | "DU/2020/1415" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2020/2176" => .uchylony
  | "DU/2020/2207" => .uchylony
  | "DU/2020/537" => .uchylony
  | "DU/2021/1062" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1558" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1630" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1899" => .uchylony
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1933" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2141" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/2192" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/401" => .obowiazujacy
  | "DU/2021/478" => .uchylony
  | "DU/2021/573" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/66" => .uchylony
  | "DU/2021/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/21"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/157"⟩, ⟨1, "DU/2021/21"⟩, ⟨21, "DU/2021/619"⟩, ⟨21, "DU/2021/1630"⟩, ⟨21, "DU/2021/2141"⟩, ⟨21, "DU/2018/1668"⟩, ⟨28, "DU/1980/18"⟩, ⟨89, "DU/2021/1080"⟩, ⟨89, "DU/2021/1236"⟩, ⟨89, "DU/2021/2052"⟩, ⟨89, "DU/2001/1070"⟩, ⟨89, "DU/2016/177"⟩, ⟨105, "DU/2001/1070"⟩, ⟨106, "DU/1998/1125"⟩, ⟨141, "DU/2021/1598"⟩, ⟨141, "DU/2021/1641"⟩, ⟨141, "DU/2001/1198"⟩, ⟨203, "DU/2002/1679"⟩, ⟨433, "DU/2021/1621"⟩, ⟨433, "DU/2021/1834"⟩, ⟨433, "DU/1999/636"⟩, ⟨495, "DU/2002/1679"⟩, ⟨509, "DU/2002/1679"⟩, ⟨537, "DU/2021/1598"⟩, ⟨537, "DU/2021/2054"⟩, ⟨537, "DU/2019/2019"⟩, ⟨561, "DU/1998/1125"⟩, ⟨564, "DU/2021/353"⟩, ⟨564, "DU/2021/794"⟩, ⟨564, "DU/2021/1621"⟩, ⟨564, "DU/2021/1981"⟩, ⟨564, "DU/2021/2105"⟩, ⟨564, "DU/1998/1118"⟩, ⟨578, "DU/2009/1240"⟩, ⟨579, "DU/2021/2105"⟩, ⟨579, "DU/2021/2106"⟩, ⟨579, "DU/1994/591"⟩, ⟨583, "DU/1997/741"⟩, ⟨584, "DU/2016/2259"⟩, ⟨584, "DU/1994/591"⟩, ⟨588, "DU/2016/177"⟩, ⟨589, "DU/2017/1139"⟩, ⟨589, "DU/2018/1443"⟩, ⟨599, "DU/2021/401"⟩, ⟨599, "DU/2021/1558"⟩, ⟨599, "DU/2021/2192"⟩, ⟨599, "DU/1991/31"⟩, ⟨600, "DU/2021/2105"⟩, ⟨600, "DU/2018/646"⟩, ⟨601, "DU/2021/1981"⟩, ⟨601, "DU/1997/776"⟩, ⟨606, "DU/1994/83"⟩, ⟨607, "DU/1991/350"⟩, ⟨622, "DU/2021/1927"⟩, ⟨622, "DU/2021/2105"⟩, ⟨622, "DU/2021/2106"⟩, ⟨622, "DU/1992/86"⟩, ⟨627, "DU/1992/86"⟩, ⟨629, "DU/2021/1598"⟩, ⟨629, "DU/2021/2106"⟩, ⟨629, "DU/1994/591"⟩, ⟨641, "DU/2001/1070"⟩, ⟨642, "DU/2001/1070"⟩, ⟨648, "DU/1997/753"⟩, ⟨649, "DU/1997/753"⟩, ⟨650, "DU/1997/753"⟩, ⟨653, "DU/1997/753"⟩, ⟨674, "DU/1998/1125"⟩, ⟨688, "DU/2007/433"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1366"⟩, ⟨21, "DU/2021/478"⟩, ⟨28, "DU/2019/1509"⟩, ⟨89, "DU/2020/2072"⟩, ⟨89, "DU/2021/66"⟩, ⟨106, "DU/2018/577"⟩, ⟨141, "DU/2020/2176"⟩, ⟨203, "DU/2020/2207"⟩, ⟨433, "DU/2021/1133"⟩, ⟨537, "DU/2021/1129"⟩, ⟨561, "DU/2020/537"⟩, ⟨564, "DU/2021/291"⟩, ⟨578, "DU/2021/305"⟩, ⟨579, "DU/2021/217"⟩, ⟨583, "DU/2021/1899"⟩, ⟨584, "DU/2021/1933"⟩, ⟨599, "DU/2019/1170"⟩, ⟨600, "DU/2021/162"⟩, ⟨601, "DU/2021/573"⟩, ⟨606, "DU/2021/1062"⟩, ⟨607, "DU/2021/1128"⟩, ⟨622, "DU/2021/1800"⟩, ⟨629, "DU/2020/1415"⟩, ⟨688, "DU/2005/1410"⟩, ⟨688, "DU/2005/2204"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_157
