import PlLaw.Ext

/-! DU/2016/961: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_961
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/724" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1436" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1680" => .uchylony
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/909" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/977" => .uchylony
  | "DU/2024/195" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/961"⟩, ⟨1, "DU/2023/553"⟩, ⟨2, "DU/2023/1688"⟩, ⟨4, "DU/2023/553"⟩, ⟨5, "DU/2023/1688"⟩, ⟨15, "DU/2023/1688"⟩, ⟨15, "DU/2023/2029"⟩, ⟨15, "DU/1991/131"⟩, ⟨16, "DU/2003/717"⟩, ⟨16, "DU/1994/414"⟩, ⟨16, "DU/2008/1227"⟩, ⟨18, "DU/2023/1597"⟩, ⟨18, "DU/2023/1681"⟩, ⟨18, "DU/2023/1762"⟩, ⟨18, "DU/2015/478"⟩, ⟨24, "DU/1997/348"⟩, ⟨25, "DU/2023/1688"⟩, ⟨25, "DU/2023/2029"⟩, ⟨25, "DU/1997/348"⟩, ⟨25, "DU/2003/717"⟩, ⟨25, "DU/2015/1265"⟩, ⟨26, "DU/2015/478"⟩, ⟨27, "DU/1997/348"⟩, ⟨39, "DU/2015/1265"⟩, ⟨40, "DU/2003/717"⟩, ⟨41, "DU/2003/717"⟩, ⟨44, "DU/2015/1265"⟩, ⟨45, "DU/2015/1265"⟩, ⟨57, "DU/2023/1688"⟩, ⟨57, "DU/2023/1890"⟩, ⟨57, "DU/2004/880"⟩, ⟨88, "DU/2015/1265"⟩, ⟨90, "DU/2003/717"⟩, ⟨92, "DU/2003/717"⟩, ⟨95, "DU/2003/717"⟩, ⟨98, "DU/2003/717"⟩, ⟨102, "DU/2003/717"⟩, ⟨106, "DU/2023/909"⟩, ⟨106, "DU/2023/1938"⟩, ⟨106, "DU/2008/1570"⟩, ⟨109, "DU/2003/717"⟩, ⟨112, "DU/2015/478"⟩, ⟨120, "DU/1997/348"⟩, ⟨123, "DU/2015/478"⟩, ⟨127, "DU/2015/478"⟩, ⟨128, "DU/2015/478"⟩, ⟨136, "DU/2023/1615"⟩, ⟨136, "DU/2023/1890"⟩, ⟨136, "DU/2023/1933"⟩, ⟨136, "DU/1964/93"⟩, ⟨138, "DU/2023/803"⟩, ⟨138, "DU/1960/168"⟩, ⟨140, "DU/1994/414"⟩, ⟨141, "DU/1994/414"⟩, ⟨168, "DU/1997/348"⟩, ⟨183, "DU/2002/1204"⟩, ⟨194, "DU/1997/553"⟩, ⟨214, "DU/2005/565"⟩, ⟨237, "DU/2002/1204"⟩, ⟨239, "DU/2012/1529"⟩, ⟨239, "DU/2002/1204"⟩, ⟨250, "DU/2023/1429"⟩, ⟨250, "DU/2023/1672"⟩, ⟨250, "DU/1998/1118"⟩, ⟨264, "DU/2023/2760"⟩, ⟨264, "DU/1997/926"⟩, ⟨266, "DU/1964/296"⟩, ⟨276, "DU/1994/414"⟩, ⟨280, "DU/1994/414"⟩, ⟨281, "DU/1994/414"⟩, ⟨290, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/724"⟩, ⟨15, "DU/2023/960"⟩, ⟨16, "DU/2023/977"⟩, ⟨16, "DU/2023/682"⟩, ⟨16, "DU/2023/1094"⟩, ⟨18, "DU/2023/1436"⟩, ⟨24, "DU/2022/1385"⟩, ⟨25, "DU/2023/1680"⟩, ⟨57, "DU/2023/1336"⟩, ⟨67, "DU/2024/195"⟩, ⟨67, "DU/2018/1496"⟩, ⟨106, "DU/2023/1284"⟩, ⟨136, "DU/2023/1610"⟩, ⟨138, "DU/2023/775"⟩, ⟨183, "DU/2020/344"⟩, ⟨239, "DU/2023/1640"⟩, ⟨250, "DU/2023/1251"⟩, ⟨264, "DU/2023/2383"⟩, ⟨266, "DU/2023/1550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_961
