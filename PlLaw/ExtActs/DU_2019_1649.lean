import PlLaw.Ext

/-! DU/2019/1649: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1649
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/67" => .uchylony
  | "DU/2018/1603" => .obowiazujacy
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2386" => .uchylony
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1010" => .uchylony
  | "DU/2019/118" => .uchylony
  | "DU/2019/1291" => .uchylony
  | "DU/2019/1358" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/43" => .uchylony
  | "DU/2019/517" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/869" => .uchylony
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1469"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/1964/296"⟩, ⟨7, "DU/2019/1358"⟩, ⟨7, "DU/2019/1394"⟩, ⟨7, "DU/2019/1495"⟩, ⟨7, "DU/2019/1622"⟩, ⟨7, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨15, "DU/1993/211"⟩, ⟨18, "DU/1997/926"⟩, ⟨20, "DU/2019/1649"⟩, ⟨20, "DU/2013/403"⟩, ⟨22, "DU/2019/1649"⟩, ⟨22, "DU/1997/939"⟩, ⟨22, "DU/2013/403"⟩, ⟨23, "DU/2019/1495"⟩, ⟨23, "DU/1998/930"⟩, ⟨30, "DU/2019/1622"⟩, ⟨30, "DU/2009/1240"⟩, ⟨33, "DU/2012/855"⟩, ⟨34, "DU/2013/403"⟩, ⟨65, "DU/2016/1020"⟩, ⟨65, "DU/2016/1579"⟩, ⟨65, "DU/2016/1920"⟩, ⟨65, "DU/2018/1603"⟩, ⟨69, "DU/2019/1495"⟩, ⟨69, "DU/2018/647"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1460"⟩, ⟨7, "DU/2019/1387"⟩, ⟨11, "DU/2019/865"⟩, ⟨15, "DU/2019/1010"⟩, ⟨18, "DU/2019/900"⟩, ⟨20, "DU/2019/118"⟩, ⟨22, "DU/2018/2187"⟩, ⟨22, "DU/2019/118"⟩, ⟨23, "DU/2019/43"⟩, ⟨30, "DU/2019/869"⟩, ⟨33, "DU/2018/2386"⟩, ⟨34, "DU/2019/118"⟩, ⟨68, "DU/2019/517"⟩, ⟨68, "DU/2017/67"⟩, ⟨69, "DU/2019/1291"⟩, ⟨90, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1649
