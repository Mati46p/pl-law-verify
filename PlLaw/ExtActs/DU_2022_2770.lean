import PlLaw.Ext

/-! DU/2022/2770: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2770
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2016/2020" => .obowiazujacy
  | "DU/2016/2173" => .obowiazujacy
  | "DU/2016/652" => .obowiazujacy
  | "DU/2017/1200" => .obowiazujacy
  | "DU/2017/1774" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1942" => .obowiazujacy
  | "DU/2018/2092" => .obowiazujacy
  | "DU/2018/2130" => .obowiazujacy
  | "DU/2018/2435" => .uchylony
  | "DU/2019/399" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2020/278" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/945" => .obowiazujacy
  | "DU/2021/1057" => .uchylony
  | "DU/2021/2445" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1657" => .uchylony
  | "DU/2022/1681" => .uchylony
  | "DU/2022/1720" => .uchylony
  | "DU/2022/1731" => .uchylony
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2022/633" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1733"⟩, ⟨0, "DU/2022/2731"⟩, ⟨0, "DU/1997/152"⟩, ⟨20, "DU/2022/2674"⟩, ⟨20, "DU/2004/2135"⟩, ⟨63, "DU/2006/1410"⟩, ⟨75, "DU/2022/1733"⟩, ⟨75, "DU/2022/2705"⟩, ⟨75, "DU/2006/1410"⟩, ⟨90, "DU/2022/2280"⟩, ⟨90, "DU/2022/2674"⟩, ⟨90, "DU/2022/2705"⟩, ⟨90, "DU/2008/1570"⟩, ⟨97, "DU/2022/655"⟩, ⟨97, "DU/2022/974"⟩, ⟨97, "DU/2022/1079"⟩, ⟨97, "DU/2022/2280"⟩, ⟨97, "DU/2022/2705"⟩, ⟨97, "DU/2011/654"⟩, ⟨99, "DU/2022/655"⟩, ⟨103, "DU/2014/1741"⟩, ⟨108, "DU/2016/652"⟩, ⟨108, "DU/2018/2092"⟩, ⟨111, "DU/2016/2020"⟩, ⟨114, "DU/2016/2173"⟩, ⟨114, "DU/2017/1774"⟩, ⟨117, "DU/2017/1200"⟩, ⟨117, "DU/2019/399"⟩, ⟨125, "DU/2018/1115"⟩, ⟨125, "DU/2018/1942"⟩, ⟨125, "DU/2018/2130"⟩, ⟨125, "DU/2020/2401"⟩, ⟨128, "DU/2020/945"⟩, ⟨131, "DU/2020/1291"⟩, ⟨141, "DU/2022/1855"⟩, ⟨144, "DU/2020/568"⟩, ⟨173, "DU/2022/1079"⟩, ⟨173, "DU/2022/1846"⟩, ⟨173, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1731"⟩, ⟨20, "DU/2022/2561"⟩, ⟨75, "DU/2022/1720"⟩, ⟨90, "DU/2022/1657"⟩, ⟨97, "DU/2022/633"⟩, ⟨99, "DU/2003/1750"⟩, ⟨100, "DU/2003/1750"⟩, ⟨101, "DU/2003/1750"⟩, ⟨103, "DU/2022/1681"⟩, ⟨111, "DU/2020/2400"⟩, ⟨111, "DU/2021/2445"⟩, ⟨114, "DU/2018/2435"⟩, ⟨114, "DU/2020/278"⟩, ⟨114, "DU/2020/2400"⟩, ⟨114, "DU/2021/2445"⟩, ⟨125, "DU/2020/2400"⟩, ⟨125, "DU/2021/2445"⟩, ⟨138, "DU/2021/2445"⟩, ⟨173, "DU/2021/1057"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2770
