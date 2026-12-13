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
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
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
  | "DU/2020/398" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/396" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1328" => .uchylony
  | "DU/2022/1425" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1727" => .uchylony
  | "DU/2022/1900" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2287" => .uchylony
  | "DU/2022/2305" => .uchylony
  | "DU/2022/240" => .uchylony
  | "DU/2022/2461" => .obowiazujacy
  | "DU/2022/2470" => .uchylony
  | "DU/2022/2476" => .obowiazujacy
  | "DU/2022/2528" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2632" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | "DU/2022/557" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/171" => .uchylony
  | "DU/2023/194" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/390" => .uchylony
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/581" => .uchylony
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/66" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/904"⟩, ⟨14, "DU/2022/655"⟩, ⟨14, "DU/1998/1117"⟩, ⟨30, "DU/1990/179"⟩, ⟨31, "DU/1990/462"⟩, ⟨32, "DU/2023/240"⟩, ⟨32, "DU/2023/347"⟩, ⟨32, "DU/2023/641"⟩, ⟨32, "DU/1991/400"⟩, ⟨33, "DU/2022/1488"⟩, ⟨33, "DU/2022/2185"⟩, ⟨33, "DU/2023/240"⟩, ⟨33, "DU/2023/347"⟩, ⟨33, "DU/2002/676"⟩, ⟨34, "DU/2023/240"⟩, ⟨34, "DU/2023/347"⟩, ⟨34, "DU/2006/708"⟩, ⟨35, "DU/2023/347"⟩, ⟨35, "DU/2006/710"⟩, ⟨36, "DU/2023/240"⟩, ⟨36, "DU/2023/347"⟩, ⟨36, "DU/2023/641"⟩, ⟨36, "DU/2010/523"⟩, ⟨37, "DU/2023/556"⟩, ⟨37, "DU/2023/588"⟩, ⟨37, "DU/2023/641"⟩, ⟨37, "DU/2016/1947"⟩, ⟨38, "DU/2022/2600"⟩, ⟨38, "DU/2023/240"⟩, ⟨38, "DU/2023/347"⟩, ⟨38, "DU/2023/641"⟩, ⟨38, "DU/2018/138"⟩, ⟨39, "DU/2023/240"⟩, ⟨39, "DU/2023/347"⟩, ⟨39, "DU/2023/641"⟩, ⟨39, "DU/2018/729"⟩, ⟨40, "DU/2023/347"⟩, ⟨40, "DU/2023/641"⟩, ⟨40, "DU/2022/655"⟩, ⟨41, "DU/2022/1504"⟩, ⟨41, "DU/2022/2461"⟩, ⟨41, "DU/1998/1118"⟩, ⟨48, "DU/1998/1118"⟩, ⟨66, "DU/1964/296"⟩, ⟨67, "DU/1964/296"⟩, ⟨72, "DU/1998/1118"⟩, ⟨73, "DU/2022/2476"⟩, ⟨73, "DU/2023/347"⟩, ⟨73, "DU/2023/641"⟩, ⟨73, "DU/1994/214"⟩, ⟨73, "DU/1994/36"⟩, ⟨74, "DU/2022/2461"⟩, ⟨74, "DU/1974/117"⟩, ⟨78, "DU/1991/350"⟩, ⟨79, "DU/2023/658"⟩, ⟨81, "DU/2023/347"⟩, ⟨81, "DU/1994/36"⟩, ⟨82, "DU/2022/2476"⟩, ⟨82, "DU/2023/347"⟩, ⟨82, "DU/2023/641"⟩, ⟨82, "DU/1994/214"⟩, ⟨87, "DU/2022/2476"⟩, ⟨87, "DU/2003/1268"⟩, ⟨93, "DU/2003/2255"⟩, ⟨98, "DU/2019/303"⟩, ⟨98, "DU/2023/658"⟩, ⟨99, "DU/2022/2674"⟩, ⟨99, "DU/2022/2770"⟩, ⟨99, "DU/2023/605"⟩, ⟨99, "DU/2004/2135"⟩, ⟨104, "DU/2007/1378"⟩, ⟨107, "DU/2009/1240"⟩, ⟨108, "DU/2022/2705"⟩, ⟨108, "DU/2011/1241"⟩, ⟨109, "DU/2014/1822"⟩, ⟨110, "DU/2023/556"⟩, ⟨110, "DU/2023/588"⟩, ⟨110, "DU/2023/641"⟩, ⟨110, "DU/2016/1947"⟩, ⟨115, "DU/2021/2490"⟩, ⟨129, "DU/2002/676"⟩, ⟨130, "DU/2016/1947"⟩, ⟨131, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2022/2632"⟩, ⟨14, "DU/2021/396"⟩, ⟨30, "DU/2023/171"⟩, ⟨31, "DU/2022/1061"⟩, ⟨32, "DU/2022/1969"⟩, ⟨33, "DU/2022/557"⟩, ⟨34, "DU/2022/1900"⟩, ⟨35, "DU/2022/1328"⟩, ⟨36, "DU/2022/2470"⟩, ⟨37, "DU/2023/615"⟩, ⟨38, "DU/2023/66"⟩, ⟨39, "DU/2022/1727"⟩, ⟨40, "DU/2022/2305"⟩, ⟨41, "DU/2022/504"⟩, ⟨66, "DU/2021/1805"⟩, ⟨73, "DU/2022/1626"⟩, ⟨73, "DU/2022/2528"⟩, ⟨74, "DU/2022/2287"⟩, ⟨78, "DU/2022/2647"⟩, ⟨81, "DU/2022/2528"⟩, ⟨82, "DU/2022/1626"⟩, ⟨87, "DU/2022/240"⟩, ⟨93, "DU/2023/390"⟩, ⟨99, "DU/2022/2561"⟩, ⟨104, "DU/2023/581"⟩, ⟨107, "DU/2022/1634"⟩, ⟨108, "DU/2022/1425"⟩, ⟨109, "DU/2020/398"⟩, ⟨110, "DU/2023/615"⟩, ⟨115, "DU/2023/194"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_658
