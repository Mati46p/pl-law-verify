import PlLaw.Ext

/-! DU/2003/721: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_721
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1073" => .obowiazujacy
  | "DU/2021/485" => .uchylony
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/162" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/633" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | "DU/2024/54" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2003/721"⟩, ⟨1, "DU/2023/2029"⟩, ⟨2, "DU/2023/1890"⟩, ⟨4, "DU/2023/2029"⟩, ⟨5, "DU/2023/1890"⟩, ⟨8, "DU/2023/760"⟩, ⟨8, "DU/2023/1193"⟩, ⟨8, "DU/2023/1688"⟩, ⟨8, "DU/1985/60"⟩, ⟨18, "DU/2008/1227"⟩, ⟨23, "DU/1960/168"⟩, ⟨32, "DU/1994/414"⟩, ⟨35, "DU/1985/60"⟩, ⟨36, "DU/1985/60"⟩, ⟨37, "DU/1985/60"⟩, ⟨38, "DU/1985/60"⟩, ⟨39, "DU/1985/60"⟩, ⟨41, "DU/2008/1227"⟩, ⟨42, "DU/2023/1796"⟩, ⟨42, "DU/1997/44"⟩, ⟨54, "DU/2023/1688"⟩, ⟨54, "DU/2023/1890"⟩, ⟨54, "DU/2023/1963"⟩, ⟨54, "DU/2023/2029"⟩, ⟨54, "DU/2017/1566"⟩, ⟨65, "DU/1960/168"⟩, ⟨66, "DU/1960/168"⟩, ⟨87, "DU/1997/741"⟩, ⟨94, "DU/2008/1227"⟩, ⟨95, "DU/1960/168"⟩, ⟨108, "DU/1994/414"⟩, ⟨109, "DU/2023/28"⟩, ⟨109, "DU/2023/1688"⟩, ⟨109, "DU/2015/1777"⟩, ⟨110, "DU/2008/1227"⟩, ⟨111, "DU/2021/1073"⟩, ⟨111, "DU/2014/40"⟩, ⟨170, "DU/2014/40"⟩, ⟨176, "DU/2023/1688"⟩, ⟨176, "DU/2023/1933"⟩, ⟨176, "DU/1991/444"⟩, ⟨185, "DU/1997/741"⟩, ⟨204, "DU/2017/1566"⟩, ⟨206, "DU/1964/93"⟩, ⟨209, "DU/1991/444"⟩, ⟨222, "DU/1991/444"⟩, ⟨232, "DU/2023/1615"⟩, ⟨232, "DU/2023/1688"⟩, ⟨232, "DU/2023/1762"⟩, ⟨232, "DU/1989/163"⟩, ⟨239, "DU/2023/347"⟩, ⟨239, "DU/2023/641"⟩, ⟨239, "DU/2023/1615"⟩, ⟨239, "DU/2023/1834"⟩, ⟨239, "DU/2023/1872"⟩, ⟨239, "DU/2022/655"⟩, ⟨264, "DU/1960/168"⟩, ⟨265, "DU/1960/168"⟩, ⟨268, "DU/2008/1227"⟩, ⟨271, "DU/1994/414"⟩, ⟨273, "DU/2001/627"⟩, ⟨273, "DU/1994/414"⟩, ⟨274, "DU/2001/627"⟩, ⟨275, "DU/2001/627"⟩, ⟨278, "DU/1994/414"⟩, ⟨282, "DU/2023/951"⟩, ⟨282, "DU/2023/1688"⟩, ⟨282, "DU/2023/1904"⟩, ⟨282, "DU/2023/2029"⟩, ⟨282, "DU/2008/1227"⟩, ⟨282, "DU/2003/1568"⟩, ⟨282, "DU/2017/1566"⟩, ⟨282, "DU/1989/163"⟩, ⟨284, "DU/1989/163"⟩, ⟨294, "DU/2008/1227"⟩, ⟨298, "DU/1994/414"⟩, ⟨299, "DU/2017/1566"⟩, ⟨302, "DU/2023/1720"⟩, ⟨302, "DU/2019/2019"⟩, ⟨303, "DU/2019/2019"⟩, ⟨317, "DU/2022/2707"⟩, ⟨317, "DU/2023/760"⟩, ⟨317, "DU/2023/1193"⟩, ⟨317, "DU/2023/1688"⟩, ⟨317, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/162"⟩, ⟨8, "DU/2023/645"⟩, ⟨18, "DU/2023/1094"⟩, ⟨32, "DU/2023/682"⟩, ⟨54, "DU/2023/1478"⟩, ⟨87, "DU/2023/344"⟩, ⟨109, "DU/2021/485"⟩, ⟨176, "DU/2023/1356"⟩, ⟨232, "DU/2023/1752"⟩, ⟨239, "DU/2022/2305"⟩, ⟨273, "DU/2024/54"⟩, ⟨282, "DU/2022/840"⟩, ⟨282, "DU/2023/633"⟩, ⟨302, "DU/2023/1605"⟩, ⟨317, "DU/2022/2483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_721
