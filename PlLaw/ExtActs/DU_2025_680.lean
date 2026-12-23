import PlLaw.Ext

/-! DU/2025/680: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_680
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/835" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2010/992" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/756" => .obowiazujacy
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨37, "DU/1991/350"⟩, ⟨38, "DU/1991/464"⟩, ⟨39, "DU/1992/86"⟩, ⟨40, "DU/2000/959"⟩, ⟨41, "DU/2001/906"⟩, ⟨62, "DU/2003/717"⟩, ⟨63, "DU/2006/1844"⟩, ⟨66, "DU/2008/1459"⟩, ⟨77, "DU/2006/1844"⟩, ⟨77, "DU/1995/654"⟩, ⟨87, "DU/2004/1291"⟩, ⟨91, "DU/2006/1844"⟩, ⟨99, "DU/2004/535"⟩, ⟨117, "DU/2010/835"⟩, ⟨118, "DU/2010/963"⟩, ⟨119, "DU/2010/992"⟩, ⟨120, "DU/2017/1529"⟩, ⟨123, "DU/2017/1566"⟩, ⟨131, "DU/2022/2456"⟩, ⟨134, "DU/2024/1473"⟩, ⟨143, "DU/2011/1385"⟩, ⟨149, "DU/2017/1566"⟩, ⟨150, "DU/2011/1385"⟩, ⟨155, "DU/2017/1566"⟩, ⟨156, "DU/2003/592"⟩, ⟨158, "DU/2003/592"⟩, ⟨161, "DU/2001/733"⟩, ⟨181, "DU/2001/906"⟩, ⟨184, "DU/1994/414"⟩, ⟨185, "DU/1994/414"⟩, ⟨194, "DU/1964/93"⟩, ⟨200, "DU/2014/1200"⟩, ⟨201, "DU/1994/414"⟩, ⟨205, "DU/2004/593"⟩, ⟨211, "DU/2018/756"⟩, ⟨211, "DU/1964/93"⟩, ⟨231, "DU/2004/593"⟩, ⟨235, "DU/2009/1240"⟩, ⟨235, "DU/2004/593"⟩, ⟨239, "DU/2002/1679"⟩, ⟨241, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_680
