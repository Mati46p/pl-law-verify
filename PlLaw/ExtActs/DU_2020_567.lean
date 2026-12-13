import PlLaw.Ext

/-! DU/2020/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2019/1222" => .uchylony
  | "DU/2019/1239" => .uchylony
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1405" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2019/499" => .uchylony
  | "DU/2019/59" => .uchylony
  | "DU/2019/786" => .uchylony
  | "DU/2019/849" => .uchylony
  | "DU/2019/952" => .uchylony
  | "DU/2019/993" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/295" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/514" => .uchylony
  | "DU/2020/562" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/322"⟩, ⟨0, "DU/2020/374"⟩, ⟨0, "DU/1985/49"⟩, ⟨5, "DU/1997/152"⟩, ⟨13, "DU/1997/681"⟩, ⟨24, "DU/2001/1381"⟩, ⟨53, "DU/2005/1411"⟩, ⟨54, "DU/2019/1590"⟩, ⟨54, "DU/2020/374"⟩, ⟨54, "DU/2006/1410"⟩, ⟨55, "DU/2019/1495"⟩, ⟨55, "DU/2020/284"⟩, ⟨55, "DU/2020/322"⟩, ⟨55, "DU/2020/374"⟩, ⟨55, "DU/2008/1570"⟩, ⟨97, "DU/2011/654"⟩, ⟨98, "DU/2011/1039"⟩, ⟨99, "DU/2015/1994"⟩, ⟨107, "DU/2019/2194"⟩, ⟨107, "DU/2017/599"⟩, ⟨113, "DU/2018/2219"⟩, ⟨114, "DU/2019/447"⟩, ⟨117, "DU/2020/374"⟩, ⟨136, "DU/2019/1495"⟩, ⟨136, "DU/2020/284"⟩, ⟨136, "DU/2020/322"⟩, ⟨136, "DU/2020/374"⟩, ⟨136, "DU/2008/1570"⟩, ⟨136, "DU/2005/1411"⟩, ⟨138, "DU/2004/2135"⟩, ⟨139, "DU/2004/2135"⟩, ⟨140, "DU/2019/1590"⟩, ⟨140, "DU/2020/374"⟩, ⟨140, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/59"⟩, ⟨5, "DU/2020/514"⟩, ⟨13, "DU/2019/1222"⟩, ⟨16, "DU/2019/849"⟩, ⟨16, "DU/2001/1083"⟩, ⟨24, "DU/2019/499"⟩, ⟨53, "DU/2019/1405"⟩, ⟨54, "DU/2019/993"⟩, ⟨55, "DU/2019/1239"⟩, ⟨97, "DU/2020/295"⟩, ⟨98, "DU/2020/562"⟩, ⟨99, "DU/2019/952"⟩, ⟨107, "DU/2019/786"⟩, ⟨136, "DU/2019/1239"⟩, ⟨136, "DU/2019/1405"⟩, ⟨138, "DU/2019/1373"⟩, ⟨140, "DU/2019/993"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_567
