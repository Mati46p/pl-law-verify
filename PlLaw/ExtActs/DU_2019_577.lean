import PlLaw.Ext

/-! DU/2019/577: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_577
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1479" => .uchylony
  | "DU/2016/1496" => .uchylony
  | "DU/2016/1725" => .uchylony
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/2183" => .uchylony
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/2094" => .uchylony
  | "DU/2018/2134" => .uchylony
  | "DU/2018/2220" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2272" => .uchylony
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/537" => .uchylony
  | "DU/2019/576" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2399"⟩, ⟨0, "DU/2013/1650"⟩, ⟨48, "DU/1997/553"⟩, ⟨144, "DU/2018/1668"⟩, ⟨163, "DU/2018/1669"⟩, ⟨163, "DU/1991/27"⟩, ⟨166, "DU/2018/1669"⟩, ⟨166, "DU/1991/179"⟩, ⟨169, "DU/1997/152"⟩, ⟨172, "DU/2018/1669"⟩, ⟨172, "DU/2001/42"⟩, ⟨175, "DU/2018/2354"⟩, ⟨175, "DU/2019/60"⟩, ⟨175, "DU/2019/303"⟩, ⟨175, "DU/2003/2255"⟩, ⟨183, "DU/2011/1039"⟩, ⟨186, "DU/2019/534"⟩, ⟨186, "DU/2016/65"⟩, ⟨189, "DU/2018/2354"⟩, ⟨189, "DU/2019/60"⟩, ⟨189, "DU/2019/303"⟩, ⟨189, "DU/2016/195"⟩, ⟨192, "DU/2018/1668"⟩, ⟨192, "DU/2018/2024"⟩, ⟨192, "DU/2018/2245"⟩, ⟨192, "DU/2019/276"⟩, ⟨192, "DU/2019/447"⟩, ⟨192, "DU/2019/534"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2094"⟩, ⟨144, "DU/2005/1365"⟩, ⟨145, "DU/2005/1365"⟩, ⟨163, "DU/2016/1479"⟩, ⟨166, "DU/2016/1496"⟩, ⟨169, "DU/2019/537"⟩, ⟨172, "DU/2016/1725"⟩, ⟨175, "DU/2018/2220"⟩, ⟨178, "DU/2018/1265"⟩, ⟨178, "DU/2004/1001"⟩, ⟨183, "DU/2019/576"⟩, ⟨186, "DU/2018/2272"⟩, ⟨189, "DU/2018/2134"⟩, ⟨201, "DU/2017/2183"⟩, ⟨201, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_577
