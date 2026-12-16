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
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/945" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨27, "DU/2004/2135"⟩, ⟨85, "DU/2006/1410"⟩, ⟨97, "DU/2006/1410"⟩, ⟨116, "DU/2008/1570"⟩, ⟨123, "DU/2011/654"⟩, ⟨125, "DU/2022/655"⟩, ⟨129, "DU/2014/1741"⟩, ⟨134, "DU/2016/652"⟩, ⟨137, "DU/2016/2020"⟩, ⟨140, "DU/2016/2173"⟩, ⟨143, "DU/2017/1200"⟩, ⟨151, "DU/2018/1115"⟩, ⟨154, "DU/2020/945"⟩, ⟨157, "DU/2020/1291"⟩, ⟨167, "DU/2022/1855"⟩, ⟨170, "DU/2020/568"⟩, ⟨199, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨125, "DU/2003/1750"⟩, ⟨126, "DU/2003/1750"⟩, ⟨127, "DU/2003/1750"⟩, ⟨164, "DU/2021/2445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2770
