import PlLaw.Ext

/-! DU/2021/159: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_159
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨60, "DU/1997/152"⟩, ⟨61, "DU/1997/681"⟩, ⟨66, "DU/1997/776"⟩, ⟨78, "DU/2002/1270"⟩, ⟨89, "DU/2004/2135"⟩, ⟨90, "DU/2006/1043"⟩, ⟨91, "DU/2006/1410"⟩, ⟨92, "DU/2007/590"⟩, ⟨93, "DU/2007/1170"⟩, ⟨94, "DU/2008/1570"⟩, ⟨97, "DU/2020/2112"⟩, ⟨98, "DU/2011/657"⟩, ⟨108, "DU/2011/696"⟩, ⟨109, "DU/2011/887"⟩, ⟨110, "DU/2013/1650"⟩, ⟨157, "DU/2015/1255"⟩, ⟨158, "DU/2018/1668"⟩, ⟨163, "DU/2019/1655"⟩, ⟨167, "DU/2020/695"⟩, ⟨175, "DU/2020/875"⟩, ⟨176, "DU/2020/1086"⟩, ⟨179, "DU/2020/1262"⟩, ⟨186, "DU/2020/2112"⟩, ⟨193, "DU/2020/875"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_159
