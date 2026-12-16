import PlLaw.Ext

/-! DU/2020/695: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_695
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨8, "DU/2020/374"⟩, ⟨9, "DU/2000/1037"⟩, ⟨11, "DU/2008/1570"⟩, ⟨23, "DU/2000/1037"⟩, ⟨25, "DU/2002/1204"⟩, ⟨38, "DU/1997/926"⟩, ⟨66, "DU/1994/591"⟩, ⟨75, "DU/1997/553"⟩, ⟨75, "DU/2005/114"⟩, ⟨75, "DU/2019/1572"⟩, ⟨76, "DU/2000/1037"⟩, ⟨77, "DU/2019/1495"⟩, ⟨77, "DU/2019/1572"⟩, ⟨79, "DU/2016/2259"⟩, ⟨81, "DU/2000/1037"⟩, ⟨81, "DU/2019/1572"⟩, ⟨82, "DU/2019/1572"⟩, ⟨86, "DU/2010/619"⟩, ⟨87, "DU/2010/618"⟩, ⟨88, "DU/2018/1669"⟩, ⟨89, "DU/2018/1668"⟩, ⟨90, "DU/2019/534"⟩, ⟨92, "DU/2018/1668"⟩, ⟨93, "DU/2018/1668"⟩, ⟨94, "DU/2018/1668"⟩, ⟨95, "DU/2018/1668"⟩, ⟨96, "DU/2018/1668"⟩, ⟨97, "DU/2018/1668"⟩, ⟨98, "DU/2018/1668"⟩, ⟨99, "DU/2018/1668"⟩, ⟨100, "DU/2018/1668"⟩, ⟨101, "DU/2018/1668"⟩, ⟨104, "DU/2018/1668"⟩, ⟨107, "DU/2018/1668"⟩, ⟨109, "DU/2018/1668"⟩, ⟨110, "DU/2018/1668"⟩, ⟨112, "DU/2018/1668"⟩, ⟨115, "DU/2018/1668"⟩, ⟨116, "DU/2018/1668"⟩, ⟨118, "DU/2010/675"⟩, ⟨118, "DU/2024/1221"⟩, ⟨120, "DU/2010/675"⟩, ⟨123, "DU/1997/602"⟩, ⟨152, "DU/2009/1540"⟩, ⟨152, "DU/1982/230"⟩, ⟨153, "DU/2010/618"⟩, ⟨154, "DU/2017/1051"⟩, ⟨157, "DU/2009/1540"⟩, ⟨159, "DU/2007/849"⟩, ⟨160, "DU/1964/296"⟩, ⟨162, "DU/2010/523"⟩, ⟨163, "DU/2010/523"⟩, ⟨165, "DU/2007/1280"⟩, ⟨166, "DU/2007/1280"⟩, ⟨168, "DU/2008/1505"⟩, ⟨172, "DU/1982/19"⟩, ⟨173, "DU/1982/19"⟩, ⟨175, "DU/2012/1529"⟩, ⟨178, "DU/2012/1529"⟩, ⟨180, "DU/2009/1540"⟩, ⟨181, "DU/1997/926"⟩, ⟨188, "DU/2012/1529"⟩, ⟨189, "DU/2008/1570"⟩, ⟨190, "DU/2018/1668"⟩, ⟨191, "DU/2011/112"⟩, ⟨206, "DU/2020/568"⟩, ⟨229, "DU/1998/887"⟩, ⟨253, "DU/2019/2020"⟩, ⟨253, "DU/2018/1669"⟩, ⟨253, "DU/2024/1222"⟩, ⟨256, "DU/2015/478"⟩, ⟨257, "DU/2009/799"⟩, ⟨258, "DU/2009/1240"⟩, ⟨259, "DU/2016/1947"⟩, ⟨260, "DU/2015/349"⟩, ⟨261, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/2004/177"⟩, ⟨113, "DU/2010/615"⟩, ⟨114, "DU/2010/615"⟩, ⟨253, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_695
