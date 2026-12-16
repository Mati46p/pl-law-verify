import PlLaw.Ext

/-! DU/2023/658: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_658
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/904"⟩, ⟨14, "DU/1998/1117"⟩, ⟨30, "DU/1990/179"⟩, ⟨31, "DU/1990/462"⟩, ⟨32, "DU/1991/400"⟩, ⟨33, "DU/2002/676"⟩, ⟨34, "DU/2006/708"⟩, ⟨35, "DU/2006/710"⟩, ⟨36, "DU/2010/523"⟩, ⟨37, "DU/2016/1947"⟩, ⟨38, "DU/2018/138"⟩, ⟨39, "DU/2018/729"⟩, ⟨40, "DU/2022/655"⟩, ⟨41, "DU/1998/1118"⟩, ⟨48, "DU/1998/1118"⟩, ⟨66, "DU/1964/296"⟩, ⟨67, "DU/1964/296"⟩, ⟨72, "DU/1998/1118"⟩, ⟨73, "DU/1994/214"⟩, ⟨73, "DU/1994/36"⟩, ⟨74, "DU/1974/117"⟩, ⟨75, "DU/2023/658"⟩, ⟨77, "DU/2023/658"⟩, ⟨77, "DU/2022/655"⟩, ⟨78, "DU/1991/350"⟩, ⟨79, "DU/2023/658"⟩, ⟨80, "DU/2023/658"⟩, ⟨81, "DU/1994/36"⟩, ⟨82, "DU/1994/214"⟩, ⟨83, "DU/2023/658"⟩, ⟨87, "DU/2003/1268"⟩, ⟨88, "DU/2023/658"⟩, ⟨93, "DU/2003/2255"⟩, ⟨95, "DU/2019/303"⟩, ⟨95, "DU/2023/658"⟩, ⟨96, "DU/2019/303"⟩, ⟨97, "DU/2019/303"⟩, ⟨98, "DU/2019/303"⟩, ⟨98, "DU/2023/658"⟩, ⟨99, "DU/2004/2135"⟩, ⟨100, "DU/2023/658"⟩, ⟨101, "DU/2023/658"⟩, ⟨101, "DU/2001/539"⟩, ⟨101, "DU/2003/2273"⟩, ⟨104, "DU/2007/1378"⟩, ⟨105, "DU/2019/303"⟩, ⟨105, "DU/2023/658"⟩, ⟨106, "DU/2019/303"⟩, ⟨107, "DU/2009/1240"⟩, ⟨108, "DU/2011/1241"⟩, ⟨109, "DU/2014/1822"⟩, ⟨110, "DU/2016/1947"⟩, ⟨115, "DU/2021/2490"⟩, ⟨129, "DU/2002/676"⟩, ⟨130, "DU/2016/1947"⟩, ⟨131, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_658
