import PlLaw.Ext

/-! DU/2009/340: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_340
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/151" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/979" => .uchylony
  | "DU/2024/1087" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/1125" => .uchylony
  | "DU/2024/1130" => .uchylony
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/278" => .obowiazujacy
  | "DU/2024/530" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/725" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/82" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/98" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/2029"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/340"⟩, ⟨1, "DU/2023/2029"⟩, ⟨8, "DU/2015/1322"⟩, ⟨11, "DU/2024/731"⟩, ⟨11, "DU/2024/1222"⟩, ⟨11, "DU/2002/1112"⟩, ⟨12, "DU/2002/1112"⟩, ⟨13, "DU/2002/1112"⟩, ⟨32, "DU/2024/834"⟩, ⟨32, "DU/2024/1222"⟩, ⟨32, "DU/1994/414"⟩, ⟨33, "DU/1991/131"⟩, ⟨34, "DU/2008/1227"⟩, ⟨35, "DU/2008/1227"⟩, ⟨36, "DU/2002/1112"⟩, ⟨41, "DU/2023/1688"⟩, ⟨41, "DU/2023/1692"⟩, ⟨41, "DU/2005/1399"⟩, ⟨50, "DU/2002/1112"⟩, ⟨53, "DU/2024/1089"⟩, ⟨53, "DU/2017/1566"⟩, ⟨82, "DU/2024/1222"⟩, ⟨82, "DU/1997/741"⟩, ⟨88, "DU/2008/1227"⟩, ⟨91, "DU/2023/2760"⟩, ⟨91, "DU/2024/858"⟩, ⟨91, "DU/2024/859"⟩, ⟨91, "DU/2024/1222"⟩, ⟨91, "DU/1966/151"⟩, ⟨98, "DU/1960/168"⟩, ⟨99, "DU/1960/168"⟩, ⟨102, "DU/2008/1227"⟩, ⟨103, "DU/2008/1227"⟩, ⟨104, "DU/1994/414"⟩, ⟨106, "DU/1991/444"⟩, ⟨106, "DU/2002/1112"⟩, ⟨108, "DU/2002/1112"⟩, ⟨109, "DU/2023/1688"⟩, ⟨109, "DU/2023/1890"⟩, ⟨109, "DU/2024/1089"⟩, ⟨109, "DU/2002/1112"⟩, ⟨109, "DU/2004/880"⟩, ⟨110, "DU/2024/82"⟩, ⟨110, "DU/1995/78"⟩, ⟨112, "DU/1966/151"⟩, ⟨115, "DU/2024/278"⟩, ⟨115, "DU/2003/717"⟩, ⟨115, "DU/2015/1777"⟩, ⟨116, "DU/1960/168"⟩, ⟨118, "DU/1997/741"⟩, ⟨128, "DU/1997/741"⟩, ⟨139, "DU/2002/1112"⟩, ⟨144, "DU/1994/414"⟩, ⟨156, "DU/2002/1112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/979"⟩, ⟨8, "DU/2024/98"⟩, ⟨11, "DU/2023/2110"⟩, ⟨32, "DU/2024/725"⟩, ⟨33, "DU/2024/1125"⟩, ⟨34, "DU/2024/1112"⟩, ⟨41, "DU/2023/151"⟩, ⟨53, "DU/2024/1087"⟩, ⟨82, "DU/2024/1145"⟩, ⟨91, "DU/2023/2505"⟩, ⟨106, "DU/2024/530"⟩, ⟨109, "DU/2023/1336"⟩, ⟨115, "DU/2024/1130"⟩, ⟨116, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_340
