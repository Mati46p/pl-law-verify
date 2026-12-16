import PlLaw.Ext

/-! DU/2013/1304: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1304
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/1116" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1359" => .uchylony
  | "DU/2021/1048" => .uchylony
  | "DU/2021/1082" => .uchylony
  | "DU/2021/1208" => .uchylony
  | "DU/2021/1445" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/2439" => .uchylony
  | "DU/2021/403" => .obowiazujacy
  | "DU/2022/101" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/172" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2022/975" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1561"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2013/1304"⟩, ⟨1, "DU/2022/1561"⟩, ⟨8, "DU/1994/388"⟩, ⟨12, "DU/2022/975"⟩, ⟨12, "DU/2022/1561"⟩, ⟨12, "DU/2001/733"⟩, ⟨17, "DU/2022/1561"⟩, ⟨17, "DU/2001/27"⟩, ⟨20, "DU/2001/733"⟩, ⟨24, "DU/2022/1561"⟩, ⟨24, "DU/2002/1922"⟩, ⟨25, "DU/2004/535"⟩, ⟨68, "DU/1997/939"⟩, ⟨76, "DU/2017/59"⟩, ⟨114, "DU/2021/403"⟩, ⟨114, "DU/2022/1561"⟩, ⟨114, "DU/2006/1354"⟩, ⟨148, "DU/2001/27"⟩, ⟨163, "DU/2022/2140"⟩, ⟨163, "DU/1964/59"⟩, ⟨175, "DU/2022/1726"⟩, ⟨175, "DU/2022/1855"⟩, ⟨175, "DU/1997/553"⟩, ⟨251, "DU/2022/1933"⟩, ⟨251, "DU/2022/2042"⟩, ⟨251, "DU/2012/1529"⟩, ⟨253, "DU/2012/1529"⟩, ⟨259, "DU/1997/926"⟩, ⟨260, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1116"⟩, ⟨8, "DU/2021/1048"⟩, ⟨12, "DU/2022/172"⟩, ⟨16, "DU/2021/1445"⟩, ⟨16, "DU/2011/1377"⟩, ⟨17, "DU/2021/1208"⟩, ⟨18, "DU/2011/1377"⟩, ⟨19, "DU/2011/1377"⟩, ⟨24, "DU/2022/101"⟩, ⟨25, "DU/2022/931"⟩, ⟨68, "DU/2021/2439"⟩, ⟨76, "DU/2021/1082"⟩, ⟨146, "DU/2011/1377"⟩, ⟨163, "DU/2020/1359"⟩, ⟨175, "DU/2022/1138"⟩, ⟨251, "DU/2022/896"⟩, ⟨259, "DU/2021/1540"⟩, ⟨265, "DU/2005/1468"⟩, ⟨299, "DU/2005/1468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1304
