import PlLaw.Ext

/-! DU/2020/285: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_285
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2011/168" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2018/1557" => .uchylony
  | "DU/2018/1967" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1252" => .uchylony
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1353" => .uchylony
  | "DU/2019/1401" => .obowiazujacy
  | "DU/2019/1480" => .uchylony
  | "DU/2019/1489" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1668" => .uchylony
  | "DU/2019/1824" => .obowiazujacy
  | "DU/2019/2166" => .obowiazujacy
  | "DU/2019/2178" => .uchylony
  | "DU/2019/269" => .uchylony
  | "DU/2019/824" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2019/915" => .uchylony
  | "DU/2019/935" => .uchylony
  | "DU/2020/140" => .uchylony
  | "DU/2020/148" => .obowiazujacy
  | "DU/2020/265" => .uchylony
  | "DU/2020/277" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/44"⟩, ⟨34, "DU/1997/926"⟩, ⟨35, "DU/1999/999"⟩, ⟨36, "DU/2019/2166"⟩, ⟨36, "DU/2001/25"⟩, ⟨47, "DU/2001/636"⟩, ⟨48, "DU/2003/2221"⟩, ⟨66, "DU/2004/287"⟩, ⟨70, "DU/2020/148"⟩, ⟨70, "DU/2004/625"⟩, ⟨76, "DU/2020/148"⟩, ⟨76, "DU/2006/127"⟩, ⟨77, "DU/2020/284"⟩, ⟨77, "DU/2006/1045"⟩, ⟨78, "DU/2020/284"⟩, ⟨78, "DU/2006/1225"⟩, ⟨83, "DU/2008/1505"⟩, ⟨88, "DU/2011/168"⟩, ⟨91, "DU/2019/1824"⟩, ⟨95, "DU/2015/222"⟩, ⟨96, "DU/2019/1401"⟩, ⟨129, "DU/2019/1495"⟩, ⟨129, "DU/2018/646"⟩, ⟨134, "DU/2019/1043"⟩, ⟨134, "DU/2019/1495"⟩, ⟨134, "DU/1974/141"⟩, ⟨136, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2178"⟩, ⟨34, "DU/2019/900"⟩, ⟨35, "DU/2019/1480"⟩, ⟨36, "DU/2019/1668"⟩, ⟨47, "DU/2020/140"⟩, ⟨48, "DU/2019/935"⟩, ⟨66, "DU/2018/1557"⟩, ⟨70, "DU/2018/1967"⟩, ⟨71, "DU/2019/915"⟩, ⟨71, "DU/2005/68"⟩, ⟨76, "DU/2019/824"⟩, ⟨77, "DU/2019/269"⟩, ⟨78, "DU/2019/1252"⟩, ⟨83, "DU/2020/265"⟩, ⟨88, "DU/2019/1489"⟩, ⟨91, "DU/2019/1353"⟩, ⟨91, "DU/2009/975"⟩, ⟨95, "DU/2020/277"⟩, ⟨129, "DU/2019/1292"⟩, ⟨134, "DU/2019/1040"⟩, ⟨136, "DU/2020/265"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_285
