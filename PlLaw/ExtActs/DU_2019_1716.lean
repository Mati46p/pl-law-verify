import PlLaw.Ext

/-! DU/2019/1716: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1716
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/2782" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/1683" => .obowiazujacy
  | "DU/2010/1508" => .uchylony
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/1933" => .uchylony
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1474" => .uchylony
  | "DU/2018/1945" => .uchylony
  | "DU/2018/2068" => .uchylony
  | "DU/2018/2204" => .uchylony
  | "DU/2018/2214" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/1124" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1527" => .obowiazujacy
  | "DU/2019/1716" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/586" => .uchylony
  | "DU/2019/642" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/44"⟩, ⟨27, "DU/2019/698"⟩, ⟨27, "DU/2019/730"⟩, ⟨27, "DU/2019/1495"⟩, ⟨27, "DU/1985/60"⟩, ⟨30, "DU/2019/125"⟩, ⟨30, "DU/2019/730"⟩, ⟨30, "DU/2019/1495"⟩, ⟨30, "DU/1991/131"⟩, ⟨55, "DU/1997/741"⟩, ⟨56, "DU/2004/959"⟩, ⟨56, "DU/2005/1683"⟩, ⟨59, "DU/2003/717"⟩, ⟨65, "DU/2003/721"⟩, ⟨66, "DU/2019/1495"⟩, ⟨66, "DU/2019/1527"⟩, ⟨66, "DU/2018/317"⟩, ⟨77, "DU/2018/1137"⟩, ⟨96, "DU/2019/53"⟩, ⟨96, "DU/2019/1091"⟩, ⟨98, "DU/2019/1716"⟩, ⟨98, "DU/1997/44"⟩, ⟨107, "DU/2019/642"⟩, ⟨107, "DU/2019/730"⟩, ⟨107, "DU/2015/222"⟩, ⟨110, "DU/2004/2782"⟩, ⟨110, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1933"⟩, ⟨27, "DU/2018/2068"⟩, ⟨30, "DU/2018/2214"⟩, ⟨55, "DU/2018/2204"⟩, ⟨56, "DU/2002/1361"⟩, ⟨56, "DU/2010/1508"⟩, ⟨59, "DU/2018/1945"⟩, ⟨65, "DU/2018/1474"⟩, ⟨66, "DU/2019/1124"⟩, ⟨98, "DU/2017/1933"⟩, ⟨107, "DU/2019/586"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1716
