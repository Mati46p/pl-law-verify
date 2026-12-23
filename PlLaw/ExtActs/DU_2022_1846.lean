import PlLaw.Ext

/-! DU/2022/1846: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1846
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1902" => .uchylony
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/481" => .uchylony
  | "DU/2021/1043" => .uchylony
  | "DU/2021/1057" => .uchylony
  | "DU/2021/1079" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1317" => .uchylony
  | "DU/2021/1354" => .uchylony
  | "DU/2021/146" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1899" => .uchylony
  | "DU/2021/1984" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/1993" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2351" => .uchylony
  | "DU/2021/2427" => .obowiazujacy
  | "DU/2021/260" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1270" => .obowiazujacy
  | "DU/2022/1275" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1390" => .obowiazujacy
  | "DU/2022/146" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1534" => .obowiazujacy
  | "DU/2022/1557" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1728" => .uchylony
  | "DU/2022/176" => .uchylony
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/273" => .uchylony
  | "DU/2022/318" => .uchylony
  | "DU/2022/44" => .uchylony
  | "DU/2022/461" => .uchylony
  | "DU/2022/503" => .uchylony
  | "DU/2022/505" => .uchylony
  | "DU/2022/514" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/727" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/765" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2022/807"⟩, ⟨3, "DU/1996/561"⟩, ⟨8, "DU/2009/340"⟩, ⟨10, "DU/1997/741"⟩, ⟨14, "DU/1989/163"⟩, ⟨15, "DU/1995/792"⟩, ⟨18, "DU/1996/561"⟩, ⟨26, "DU/2022/1488"⟩, ⟨26, "DU/2000/1037"⟩, ⟨52, "DU/2021/1491"⟩, ⟨52, "DU/2021/2052"⟩, ⟨52, "DU/2022/1301"⟩, ⟨52, "DU/1960/168"⟩, ⟨58, "DU/2022/807"⟩, ⟨58, "DU/2022/1079"⟩, ⟨58, "DU/2022/1390"⟩, ⟨58, "DU/2022/1846"⟩, ⟨58, "DU/2018/1089"⟩, ⟨59, "DU/2018/1089"⟩, ⟨60, "DU/2018/1089"⟩, ⟨61, "DU/2018/1089"⟩, ⟨62, "DU/2018/1089"⟩, ⟨63, "DU/2018/1089"⟩, ⟨65, "DU/1981/122"⟩, ⟨66, "DU/1982/147"⟩, ⟨69, "DU/1983/207"⟩, ⟨70, "DU/1989/163"⟩, ⟨78, "DU/1991/350"⟩, ⟨79, "DU/2022/1270"⟩, ⟨79, "DU/2022/1370"⟩, ⟨79, "DU/1991/464"⟩, ⟨88, "DU/2022/88"⟩, ⟨88, "DU/2022/1557"⟩, ⟨88, "DU/2022/1768"⟩, ⟨88, "DU/2022/1783"⟩, ⟨88, "DU/1994/414"⟩, ⟨92, "DU/1994/473"⟩, ⟨95, "DU/1997/741"⟩, ⟨96, "DU/2021/2105"⟩, ⟨96, "DU/2021/2427"⟩, ⟨96, "DU/2022/1265"⟩, ⟨96, "DU/2022/1301"⟩, ⟨96, "DU/1998/930"⟩, ⟨97, "DU/2022/655"⟩, ⟨97, "DU/2022/1534"⟩, ⟨97, "DU/2000/948"⟩, ⟨103, "DU/2022/1715"⟩, ⟨103, "DU/2002/1112"⟩, ⟨107, "DU/2003/717"⟩, ⟨113, "DU/2022/727"⟩, ⟨113, "DU/2003/789"⟩, ⟨121, "DU/2022/1768"⟩, ⟨121, "DU/2022/1783"⟩, ⟨121, "DU/2003/721"⟩, ⟨127, "DU/2003/592"⟩, ⟨130, "DU/2006/61"⟩, ⟨131, "DU/2022/1079"⟩, ⟨131, "DU/2006/1658"⟩, ⟨132, "DU/2006/1829"⟩, ⟨133, "DU/2022/1260"⟩, ⟨133, "DU/2022/1261"⟩, ⟨133, "DU/2022/1783"⟩, ⟨133, "DU/2008/1227"⟩, ⟨135, "DU/2018/1089"⟩, ⟨136, "DU/2018/1089"⟩, ⟨138, "DU/2018/1089"⟩, ⟨144, "DU/2018/1089"⟩, ⟨149, "DU/2009/340"⟩, ⟨150, "DU/2015/1265"⟩, ⟨151, "DU/2022/24"⟩, ⟨151, "DU/2022/764"⟩, ⟨151, "DU/2022/1079"⟩, ⟨151, "DU/2022/1370"⟩, ⟨151, "DU/2017/623"⟩, ⟨154, "DU/2022/1079"⟩, ⟨155, "DU/2022/1370"⟩, ⟨156, "DU/2022/807"⟩, ⟨156, "DU/2022/1079"⟩, ⟨156, "DU/2022/1390"⟩, ⟨156, "DU/2018/1089"⟩, ⟨266, "DU/2022/655"⟩, ⟨266, "DU/2022/1561"⟩, ⟨266, "DU/2022/1768"⟩, ⟨266, "DU/2018/2161"⟩, ⟨267, "DU/2019/630"⟩, ⟨308, "DU/2022/1390"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2022/318"⟩, ⟨7, "DU/1991/127"⟩, ⟨7, "DU/1985/99"⟩, ⟨8, "DU/2021/1079"⟩, ⟨10, "DU/2021/1899"⟩, ⟨14, "DU/2021/1990"⟩, ⟨15, "DU/2022/44"⟩, ⟨26, "DU/2022/1467"⟩, ⟨52, "DU/2021/735"⟩, ⟨58, "DU/2021/1354"⟩, ⟨65, "DU/2021/1317"⟩, ⟨66, "DU/2022/1728"⟩, ⟨69, "DU/2021/1043"⟩, ⟨70, "DU/2021/1990"⟩, ⟨78, "DU/2021/1128"⟩, ⟨79, "DU/2022/514"⟩, ⟨88, "DU/2021/2351"⟩, ⟨92, "DU/2022/765"⟩, ⟨95, "DU/2021/1899"⟩, ⟨96, "DU/2021/1993"⟩, ⟨97, "DU/2021/146"⟩, ⟨103, "DU/2022/1235"⟩, ⟨107, "DU/2022/503"⟩, ⟨113, "DU/2021/1984"⟩, ⟨121, "DU/2022/176"⟩, ⟨127, "DU/2022/461"⟩, ⟨130, "DU/2022/146"⟩, ⟨131, "DU/2021/1057"⟩, ⟨132, "DU/2021/260"⟩, ⟨133, "DU/2022/1029"⟩, ⟨149, "DU/2021/1079"⟩, ⟨150, "DU/2022/273"⟩, ⟨151, "DU/2020/481"⟩, ⟨156, "DU/2021/1354"⟩, ⟨266, "DU/2022/505"⟩, ⟨267, "DU/2022/1275"⟩, ⟨308, "DU/2017/1902"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1846
