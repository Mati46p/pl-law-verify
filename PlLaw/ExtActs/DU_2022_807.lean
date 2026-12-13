import PlLaw.Ext

/-! DU/2022/807: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_807
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2020/1228" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1526" => .uchylony
  | "DU/2020/1861" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/299" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/112" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1233" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1354" => .uchylony
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1893" => .uchylony
  | "DU/2021/1933" => .uchylony
  | "DU/2021/1961" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2180" => .uchylony
  | "DU/2021/2224" => .uchylony
  | "DU/2021/2345" => .uchylony
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/743" => .uchylony
  | "DU/2022/318" => .uchylony
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2021/2052"⟩, ⟨0, "DU/2000/1037"⟩, ⟨74, "DU/1964/296"⟩, ⟨75, "DU/1995/654"⟩, ⟨78, "DU/1996/561"⟩, ⟨79, "DU/2020/2320"⟩, ⟨79, "DU/2021/1598"⟩, ⟨79, "DU/2021/1641"⟩, ⟨79, "DU/2021/2106"⟩, ⟨79, "DU/1997/769"⟩, ⟨80, "DU/2021/2368"⟩, ⟨80, "DU/2021/2469"⟩, ⟨80, "DU/2022/350"⟩, ⟨80, "DU/1997/943"⟩, ⟨86, "DU/2000/1158"⟩, ⟨93, "DU/2003/535"⟩, ⟨94, "DU/2004/1291"⟩, ⟨95, "DU/2004/2135"⟩, ⟨99, "DU/2010/616"⟩, ⟨104, "DU/2016/2261"⟩, ⟨105, "DU/2016/2259"⟩, ⟨108, "DU/2017/1529"⟩, ⟨115, "DU/2018/1089"⟩, ⟨116, "DU/2022/583"⟩, ⟨116, "DU/2022/655"⟩, ⟨116, "DU/2022/682"⟩, ⟨116, "DU/2018/1668"⟩, ⟨122, "DU/2021/11"⟩, ⟨123, "DU/2021/2447"⟩, ⟨123, "DU/1997/553"⟩, ⟨137, "DU/2021/1162"⟩, ⟨137, "DU/2022/655"⟩, ⟨137, "DU/1974/141"⟩, ⟨138, "DU/2021/2447"⟩, ⟨138, "DU/2021/2448"⟩, ⟨138, "DU/2022/655"⟩, ⟨138, "DU/2008/1505"⟩, ⟨168, "DU/1991/350"⟩, ⟨169, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1526"⟩, ⟨74, "DU/2021/1805"⟩, ⟨75, "DU/2021/2224"⟩, ⟨78, "DU/2022/318"⟩, ⟨79, "DU/2021/112"⟩, ⟨80, "DU/2021/1893"⟩, ⟨86, "DU/2020/299"⟩, ⟨93, "DU/2020/1228"⟩, ⟨94, "DU/2021/743"⟩, ⟨95, "DU/2021/1285"⟩, ⟨99, "DU/2020/1861"⟩, ⟨104, "DU/2021/2180"⟩, ⟨105, "DU/2021/1933"⟩, ⟨108, "DU/2021/1961"⟩, ⟨115, "DU/2021/1354"⟩, ⟨116, "DU/2022/574"⟩, ⟨119, "DU/2019/229"⟩, ⟨123, "DU/2021/2345"⟩, ⟨137, "DU/2020/1320"⟩, ⟨138, "DU/2021/1233"⟩, ⟨168, "DU/2021/1128"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_807
