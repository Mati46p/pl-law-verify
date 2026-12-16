import PlLaw.Ext

/-! DU/2024/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2010/992" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨3, "DU/1990/461"⟩, ⟨4, "DU/1991/31"⟩, ⟨5, "DU/1991/350"⟩, ⟨6, "DU/1995/654"⟩, ⟨7, "DU/2000/1158"⟩, ⟨10, "DU/2000/1252"⟩, ⟨11, "DU/2002/1682"⟩, ⟨12, "DU/2003/1143"⟩, ⟨13, "DU/2004/1291"⟩, ⟨14, "DU/2006/651"⟩, ⟨15, "DU/2006/1121"⟩, ⟨16, "DU/2004/1291"⟩, ⟨17, "DU/2004/1291"⟩, ⟨18, "DU/2008/1459"⟩, ⟨30, "DU/2009/666"⟩, ⟨31, "DU/2010/992"⟩, ⟨34, "DU/2011/1385"⟩, ⟨37, "DU/2013/1291"⟩, ⟨38, "DU/2017/59"⟩, ⟨39, "DU/2018/1716"⟩, ⟨40, "DU/2018/2073"⟩, ⟨42, "DU/2022/1812"⟩, ⟨43, "DU/2023/28"⟩, ⟨49, "DU/2022/2687"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2019/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1635
