import PlLaw.Ext

/-! DU/1991/75: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_75
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/122" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/84" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1598" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1656" => .uchylony
  | "DU/2021/1858" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1031" => .uchylony
  | "DU/2022/1191" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1327" => .uchylony
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | "DU/2022/615" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1991/75"⟩, ⟨1, "DU/2022/655"⟩, ⟨87, "DU/2022/1700"⟩, ⟨87, "DU/1974/141"⟩, ⟨111, "DU/2022/655"⟩, ⟨111, "DU/1974/117"⟩, ⟨121, "DU/2022/1504"⟩, ⟨121, "DU/1998/1118"⟩, ⟨128, "DU/1998/1118"⟩, ⟨140, "DU/1998/1118"⟩, ⟨141, "DU/1998/1118"⟩, ⟨145, "DU/1998/1118"⟩, ⟨162, "DU/1998/1118"⟩, ⟨188, "DU/2004/593"⟩, ⟨189, "DU/2022/1265"⟩, ⟨189, "DU/2004/593"⟩, ⟨189, "DU/1998/1118"⟩, ⟨190, "DU/2021/1491"⟩, ⟨190, "DU/2021/2052"⟩, ⟨190, "DU/2022/1301"⟩, ⟨190, "DU/1960/168"⟩, ⟨223, "DU/1992/450"⟩, ⟨246, "DU/2022/1002"⟩, ⟨246, "DU/2022/1768"⟩, ⟨246, "DU/2022/1783"⟩, ⟨246, "DU/1997/602"⟩, ⟨258, "DU/2022/1812"⟩, ⟨258, "DU/2019/2019"⟩, ⟨267, "DU/2022/91"⟩, ⟨267, "DU/2007/1280"⟩, ⟨289, "DU/1960/168"⟩, ⟨301, "DU/2022/1265"⟩, ⟨301, "DU/2022/1812"⟩, ⟨301, "DU/2003/873"⟩, ⟨302, "DU/2003/873"⟩, ⟨324, "DU/2010/1427"⟩, ⟨352, "DU/1982/269"⟩, ⟨352, "DU/1987/180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1858"⟩, ⟨87, "DU/2022/1510"⟩, ⟨111, "DU/2021/1656"⟩, ⟨121, "DU/2022/504"⟩, ⟨188, "DU/2021/2268"⟩, ⟨189, "DU/2022/615"⟩, ⟨190, "DU/2021/735"⟩, ⟨223, "DU/2022/1031"⟩, ⟨246, "DU/2022/988"⟩, ⟨258, "DU/2022/1710"⟩, ⟨267, "DU/2019/1598"⟩, ⟨301, "DU/2022/1327"⟩, ⟨324, "DU/2022/1191"⟩, ⟨352, "DU/1982/122"⟩, ⟨352, "DU/1986/202"⟩, ⟨352, "DU/1987/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_75
