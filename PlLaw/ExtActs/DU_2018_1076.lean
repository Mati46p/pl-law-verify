import PlLaw.Ext

/-! DU/2018/1076: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1076
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/982" => .uchylony
  | "DU/2014/1175" => .obowiazujacy
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/1368" => .uchylony
  | "DU/2017/1383" => .uchylony
  | "DU/2017/1453" => .uchylony
  | "DU/2017/1543" => .obowiazujacy
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1851" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2260" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/107" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/200" => .uchylony
  | "DU/2018/291" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/511" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | "DU/2018/998" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1000"⟩, ⟨0, "DU/1997/776"⟩, ⟨39, "DU/2018/1000"⟩, ⟨39, "DU/1974/141"⟩, ⟨42, "DU/1991/350"⟩, ⟨43, "DU/1998/887"⟩, ⟨44, "DU/1998/1118"⟩, ⟨49, "DU/1999/636"⟩, ⟨54, "DU/2013/1650"⟩, ⟨54, "DU/2014/1175"⟩, ⟨54, "DU/2014/1682"⟩, ⟨54, "DU/2017/1543"⟩, ⟨54, "DU/2018/933"⟩, ⟨54, "DU/2003/1268"⟩, ⟨55, "DU/2011/887"⟩, ⟨58, "DU/2018/107"⟩, ⟨58, "DU/2018/138"⟩, ⟨58, "DU/2018/650"⟩, ⟨58, "DU/2018/1000"⟩, ⟨58, "DU/2016/195"⟩, ⟨59, "DU/2016/1860"⟩, ⟨61, "DU/2017/59"⟩, ⟨70, "DU/2017/2203"⟩, ⟨70, "DU/2018/317"⟩, ⟨75, "DU/2018/62"⟩, ⟨75, "DU/2018/1000"⟩, ⟨75, "DU/2011/887"⟩, ⟨75, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/511"⟩, ⟨39, "DU/2018/917"⟩, ⟨42, "DU/2018/200"⟩, ⟨43, "DU/2017/1778"⟩, ⟨44, "DU/2017/1383"⟩, ⟨49, "DU/2017/1368"⟩, ⟨54, "DU/2013/982"⟩, ⟨55, "DU/2018/998"⟩, ⟨58, "DU/2017/1851"⟩, ⟨70, "DU/2017/1453"⟩, ⟨70, "DU/2017/2260"⟩, ⟨70, "DU/2003/1966"⟩, ⟨75, "DU/2018/998"⟩, ⟨75, "DU/2018/291"⟩, ⟨75, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1076
