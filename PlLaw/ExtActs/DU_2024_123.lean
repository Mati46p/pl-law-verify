import PlLaw.Ext

/-! DU/2024/123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2019/2170" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2000/306"⟩, ⟨2, "DU/1982/19"⟩, ⟨3, "DU/2009/1240"⟩, ⟨5, "DU/2019/1123"⟩, ⟨6, "DU/2018/1668"⟩, ⟨8, "DU/2018/1668"⟩, ⟨9, "DU/2018/1668"⟩, ⟨23, "DU/2009/1240"⟩, ⟨24, "DU/2018/1668"⟩, ⟨25, "DU/2018/1668"⟩, ⟨26, "DU/2018/1668"⟩, ⟨40, "DU/2009/1240"⟩, ⟨46, "DU/2000/1037"⟩, ⟨57, "DU/2009/1240"⟩, ⟨59, "DU/2009/1240"⟩, ⟨74, "DU/2009/1240"⟩, ⟨80, "DU/2007/1379"⟩, ⟨83, "DU/2000/1037"⟩, ⟨94, "DU/2009/1240"⟩, ⟨110, "DU/2009/1240"⟩, ⟨112, "DU/2004/2135"⟩, ⟨118, "DU/2016/2259"⟩, ⟨119, "DU/2009/1240"⟩, ⟨123, "DU/2017/2203"⟩, ⟨123, "DU/2022/583"⟩, ⟨124, "DU/2022/583"⟩, ⟨125, "DU/2015/1223"⟩, ⟨125, "DU/2019/1532"⟩, ⟨126, "DU/2006/61"⟩, ⟨126, "DU/2003/789"⟩, ⟨127, "DU/2022/1967"⟩, ⟨127, "DU/2009/1240"⟩, ⟨134, "DU/2009/1240"⟩, ⟨135, "DU/2022/583"⟩, ⟨146, "DU/2009/1240"⟩, ⟨148, "DU/2009/1240"⟩, ⟨150, "DU/2017/2203"⟩, ⟨151, "DU/1982/19"⟩, ⟨151, "DU/2022/583"⟩, ⟨152, "DU/2017/2203"⟩, ⟨154, "DU/2001/627"⟩, ⟨155, "DU/2001/627"⟩, ⟨156, "DU/2018/2161"⟩, ⟨180, "DU/1996/561"⟩, ⟨183, "DU/1999/1255"⟩, ⟨185, "DU/2006/61"⟩, ⟨186, "DU/2017/2203"⟩, ⟨187, "DU/2018/1716"⟩, ⟨190, "DU/2018/2245"⟩, ⟨191, "DU/2019/2170"⟩, ⟨199, "DU/2022/1"⟩, ⟨200, "DU/2023/1672"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2020/2400"⟩, ⟨122, "DU/2003/1966"⟩, ⟨124, "DU/2003/1966"⟩, ⟨153, "DU/2003/1966"⟩, ⟨164, "DU/2003/1966"⟩, ⟨165, "DU/2003/1966"⟩, ⟨175, "DU/2003/1966"⟩, ⟨184, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_123
