import PlLaw.Ext

/-! DU/2023/588: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_588
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2011/690" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2020/1419" => .uchylony
  | "DU/2021/324" => .uchylony
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1688" => .uchylony
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2015" => .obowiazujacy
  | "DU/2022/2101" => .uchylony
  | "DU/2022/2132" => .uchylony
  | "DU/2022/2157" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/2268" => .uchylony
  | "DU/2022/2629" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2023/177" => .obowiazujacy
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/346" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/430" => .uchylony
  | "DU/2023/511" => .obowiazujacy
  | "DU/2023/533" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨78, "DU/2022/2185"⟩, ⟨78, "DU/1960/168"⟩, ⟨322, "DU/2022/2185"⟩, ⟨322, "DU/2022/2254"⟩, ⟨322, "DU/2023/177"⟩, ⟨322, "DU/2023/412"⟩, ⟨322, "DU/2023/588"⟩, ⟨322, "DU/2001/44"⟩, ⟨337, "DU/2001/44"⟩, ⟨523, "DU/2022/2707"⟩, ⟨523, "DU/2023/180"⟩, ⟨523, "DU/2023/326"⟩, ⟨523, "DU/2023/511"⟩, ⟨523, "DU/2023/556"⟩, ⟨523, "DU/1997/926"⟩, ⟨525, "DU/2022/2185"⟩, ⟨525, "DU/2001/508"⟩, ⟨528, "DU/2022/2185"⟩, ⟨528, "DU/2022/2254"⟩, ⟨528, "DU/2023/177"⟩, ⟨528, "DU/2023/412"⟩, ⟨528, "DU/2001/44"⟩, ⟨537, "DU/2023/412"⟩, ⟨537, "DU/2023/533"⟩, ⟨537, "DU/2003/2221"⟩, ⟨538, "DU/2022/2727"⟩, ⟨538, "DU/2023/412"⟩, ⟨538, "DU/2004/287"⟩, ⟨538, "DU/2023/588"⟩, ⟨539, "DU/2006/1225"⟩, ⟨540, "DU/2022/2015"⟩, ⟨540, "DU/2006/1539"⟩, ⟨550, "DU/2022/2727"⟩, ⟨550, "DU/2023/412"⟩, ⟨550, "DU/2008/634"⟩, ⟨550, "DU/2023/588"⟩, ⟨551, "DU/2016/1947"⟩, ⟨554, "DU/2017/623"⟩, ⟨555, "DU/2022/1370"⟩, ⟨555, "DU/2023/412"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨78, "DU/2022/2000"⟩, ⟨322, "DU/2022/1688"⟩, ⟨523, "DU/2022/2651"⟩, ⟨525, "DU/2021/324"⟩, ⟨528, "DU/2022/1688"⟩, ⟨537, "DU/2022/2101"⟩, ⟨538, "DU/2022/2629"⟩, ⟨538, "DU/2005/68"⟩, ⟨539, "DU/2022/2132"⟩, ⟨540, "DU/2020/1419"⟩, ⟨550, "DU/2022/2157"⟩, ⟨550, "DU/2005/68"⟩, ⟨551, "DU/2022/813"⟩, ⟨554, "DU/2023/430"⟩, ⟨595, "DU/2022/2268"⟩, ⟨595, "DU/2005/68"⟩, ⟨596, "DU/2023/346"⟩, ⟨596, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_588
