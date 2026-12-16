import PlLaw.Ext

/-! DU/2024/834: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_834
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1735" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | "DU/2024/123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/131"⟩, ⟨3, "DU/1994/414"⟩, ⟨11, "DU/1995/243"⟩, ⟨12, "DU/1996/492"⟩, ⟨19, "DU/1996/561"⟩, ⟨20, "DU/1997/348"⟩, ⟨37, "DU/1997/943"⟩, ⟨58, "DU/1997/602"⟩, ⟨59, "DU/1998/1118"⟩, ⟨60, "DU/2000/856"⟩, ⟨61, "DU/2001/18"⟩, ⟨64, "DU/2000/1321"⟩, ⟨67, "DU/2001/627"⟩, ⟨68, "DU/2003/449"⟩, ⟨71, "DU/2003/594"⟩, ⟨76, "DU/2003/873"⟩, ⟨84, "DU/2005/1493"⟩, ⟨96, "DU/2006/1199"⟩, ⟨99, "DU/2006/1200"⟩, ⟨102, "DU/2006/1592"⟩, ⟨106, "DU/2007/343"⟩, ⟨107, "DU/2007/589"⟩, ⟨108, "DU/2007/590"⟩, ⟨109, "DU/2007/1031"⟩, ⟨110, "DU/2007/1379"⟩, ⟨111, "DU/2008/1227"⟩, ⟨112, "DU/2009/700"⟩, ⟨115, "DU/2009/1070"⟩, ⟨120, "DU/2010/404"⟩, ⟨128, "DU/2010/616"⟩, ⟨129, "DU/2010/675"⟩, ⟨130, "DU/2010/1700"⟩, ⟨136, "DU/2011/981"⟩, ⟨137, "DU/2011/789"⟩, ⟨142, "DU/2011/1386"⟩, ⟨143, "DU/2013/1160"⟩, ⟨144, "DU/2015/478"⟩, ⟨149, "DU/2015/1265"⟩, ⟨152, "DU/2015/1272"⟩, ⟨154, "DU/2016/2259"⟩, ⟨163, "DU/2018/317"⟩, ⟨169, "DU/2018/1089"⟩, ⟨172, "DU/2018/1560"⟩, ⟨176, "DU/2018/1735"⟩, ⟨193, "DU/2019/630"⟩, ⟨200, "DU/2019/1924"⟩, ⟨201, "DU/2020/568"⟩, ⟨209, "DU/2021/255"⟩, ⟨219, "DU/2021/464"⟩, ⟨220, "DU/2021/2333"⟩, ⟨221, "DU/2022/655"⟩, ⟨222, "DU/2022/583"⟩, ⟨232, "DU/2022/2243"⟩, ⟨233, "DU/2022/2687"⟩, ⟨234, "DU/2023/203"⟩, ⟨239, "DU/2023/1831"⟩, ⟨240, "DU/2024/123"⟩, ⟨254, "DU/1974/141"⟩, ⟨255, "DU/2008/1505"⟩, ⟨278, "DU/1974/141"⟩, ⟨279, "DU/2008/1505"⟩, ⟨285, "DU/2009/1240"⟩, ⟨301, "DU/2009/1240"⟩, ⟨304, "DU/2009/1240"⟩, ⟨305, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨81, "DU/2004/1800"⟩, ⟨153, "DU/2015/1705"⟩, ⟨185, "DU/2019/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_834
