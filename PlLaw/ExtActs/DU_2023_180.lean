import PlLaw.Ext

/-! DU/2023/180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/2072" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/626" => .uchylony
  | "DU/2022/1247" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1900" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2025" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2360" => .uchylony
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2487" => .uchylony
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/660" => .uchylony
  | "DU/2022/813" => .uchylony
  | "DU/2022/835" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/171" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2022/655"⟩, ⟨15, "DU/2022/835"⟩, ⟨15, "DU/2022/2180"⟩, ⟨15, "DU/2022/2185"⟩, ⟨15, "DU/2023/180"⟩, ⟨15, "DU/2018/723"⟩, ⟨17, "DU/2022/2339"⟩, ⟨17, "DU/2022/2640"⟩, ⟨17, "DU/2022/2707"⟩, ⟨17, "DU/2023/180"⟩, ⟨17, "DU/1997/939"⟩, ⟨18, "DU/2012/855"⟩, ⟨19, "DU/2022/2640"⟩, ⟨19, "DU/2011/1175"⟩, ⟨20, "DU/2022/1488"⟩, ⟨20, "DU/2022/1933"⟩, ⟨20, "DU/2022/2185"⟩, ⟨20, "DU/2022/2640"⟩, ⟨20, "DU/2023/180"⟩, ⟨20, "DU/2005/1538"⟩, ⟨21, "DU/2022/2025"⟩, ⟨21, "DU/1997/938"⟩, ⟨22, "DU/2021/2105"⟩, ⟨22, "DU/2022/24"⟩, ⟨22, "DU/2022/974"⟩, ⟨22, "DU/2022/1570"⟩, ⟨22, "DU/2018/646"⟩, ⟨23, "DU/2018/649"⟩, ⟨24, "DU/2022/2707"⟩, ⟨24, "DU/2023/180"⟩, ⟨24, "DU/1997/926"⟩, ⟨26, "DU/2011/1175"⟩, ⟨33, "DU/2011/1175"⟩, ⟨35, "DU/2005/1538"⟩, ⟨40, "DU/2009/1240"⟩, ⟨170, "DU/2006/708"⟩, ⟨171, "DU/2016/1947"⟩, ⟨175, "DU/2021/2105"⟩, ⟨175, "DU/2022/1301"⟩, ⟨175, "DU/2017/648"⟩, ⟨180, "DU/2022/2600"⟩, ⟨180, "DU/1990/179"⟩, ⟨185, "DU/2022/2600"⟩, ⟨185, "DU/1996/491"⟩, ⟨202, "DU/2005/565"⟩, ⟨227, "DU/2022/1259"⟩, ⟨227, "DU/2022/2582"⟩, ⟨227, "DU/2016/177"⟩, ⟨228, "DU/2001/1070"⟩, ⟨265, "DU/2022/2185"⟩, ⟨265, "DU/1960/168"⟩, ⟨278, "DU/2022/2707"⟩, ⟨278, "DU/1997/926"⟩, ⟨284, "DU/2023/180"⟩, ⟨286, "DU/2022/2339"⟩, ⟨286, "DU/2022/2640"⟩, ⟨286, "DU/2022/2707"⟩, ⟨286, "DU/1997/939"⟩, ⟨289, "DU/2022/1488"⟩, ⟨289, "DU/2022/1933"⟩, ⟨289, "DU/2022/2185"⟩, ⟨289, "DU/2022/2640"⟩, ⟨289, "DU/2005/1538"⟩, ⟨290, "DU/2006/1119"⟩, ⟨295, "DU/2022/1358"⟩, ⟨295, "DU/2022/1488"⟩, ⟨295, "DU/2022/1933"⟩, ⟨295, "DU/2022/2339"⟩, ⟨295, "DU/2022/2640"⟩, ⟨295, "DU/2012/855"⟩, ⟨300, "DU/2011/1371"⟩, ⟨306, "DU/2016/1947"⟩, ⟨314, "DU/2022/655"⟩, ⟨314, "DU/2022/835"⟩, ⟨314, "DU/2022/2180"⟩, ⟨314, "DU/2022/2185"⟩, ⟨314, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2022/593"⟩, ⟨17, "DU/2022/2324"⟩, ⟨18, "DU/2022/924"⟩, ⟨19, "DU/2022/2360"⟩, ⟨20, "DU/2022/1500"⟩, ⟨22, "DU/2021/162"⟩, ⟨23, "DU/2022/470"⟩, ⟨24, "DU/2022/2651"⟩, ⟨40, "DU/2022/1634"⟩, ⟨170, "DU/2022/1900"⟩, ⟨171, "DU/2022/813"⟩, ⟨175, "DU/2021/626"⟩, ⟨180, "DU/2023/171"⟩, ⟨185, "DU/2022/2487"⟩, ⟨202, "DU/2023/57"⟩, ⟨227, "DU/2022/1247"⟩, ⟨228, "DU/2020/2072"⟩, ⟨265, "DU/2022/2000"⟩, ⟨278, "DU/2022/2651"⟩, ⟨286, "DU/2022/2324"⟩, ⟨289, "DU/2022/1500"⟩, ⟨290, "DU/2022/660"⟩, ⟨295, "DU/2022/924"⟩, ⟨306, "DU/2022/813"⟩, ⟨314, "DU/2022/593"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_180
