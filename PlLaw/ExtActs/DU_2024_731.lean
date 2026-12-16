import PlLaw.Ext

/-! DU/2024/731: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_731
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2011/1175"⟩, ⟨35, "DU/2019/2019"⟩, ⟨39, "DU/2019/848"⟩, ⟨41, "DU/2011/13"⟩, ⟨66, "DU/2019/1696"⟩, ⟨84, "DU/2011/715"⟩, ⟨84, "DU/2017/819"⟩, ⟨85, "DU/2005/1538"⟩, ⟨86, "DU/2011/1175"⟩, ⟨87, "DU/1993/34"⟩, ⟨100, "DU/1997/776"⟩, ⟨103, "DU/1997/776"⟩, ⟨156, "DU/1993/34"⟩, ⟨170, "DU/1993/34"⟩, ⟨171, "DU/1993/34"⟩, ⟨181, "DU/2019/1696"⟩, ⟨182, "DU/1994/414"⟩, ⟨346, "DU/2019/1696"⟩, ⟨352, "DU/2004/535"⟩, ⟨367, "DU/2012/1529"⟩, ⟨367, "DU/2020/2320"⟩, ⟨423, "DU/2019/1696"⟩, ⟨463, "DU/2019/1696"⟩, ⟨579, "DU/2012/1529"⟩, ⟨592, "DU/2016/1823"⟩, ⟨597, "DU/2018/646"⟩, ⟨598, "DU/1960/168"⟩, ⟨645, "DU/2019/1696"⟩, ⟨647, "DU/2019/1696"⟩, ⟨648, "DU/1991/131"⟩, ⟨649, "DU/2001/43"⟩, ⟨650, "DU/2001/1371"⟩, ⟨651, "DU/2002/1112"⟩, ⟨652, "DU/2003/789"⟩, ⟨654, "DU/2011/1175"⟩, ⟨655, "DU/2013/1635"⟩, ⟨656, "DU/2015/1348"⟩, ⟨658, "DU/2024/731"⟩, ⟨660, "DU/2019/1696"⟩, ⟨661, "DU/2024/731"⟩, ⟨662, "DU/2024/731"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨653, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_731
