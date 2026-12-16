import PlLaw.Ext

/-! DU/2006/651: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_651
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/550" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2025/1556" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1982/210"⟩, ⟨9, "DU/2003/873"⟩, ⟨14, "DU/2022/1812"⟩, ⟨22, "DU/2017/59"⟩, ⟨34, "DU/2022/1812"⟩, ⟨38, "DU/1982/210"⟩, ⟨45, "DU/2025/620"⟩, ⟨47, "DU/2025/620"⟩, ⟨49, "DU/2003/1143"⟩, ⟨50, "DU/2004/593"⟩, ⟨51, "DU/2003/2255"⟩, ⟨53, "DU/1994/535"⟩, ⟨68, "DU/2006/550"⟩, ⟨70, "DU/2018/646"⟩, ⟨71, "DU/2003/873"⟩, ⟨80, "DU/1982/210"⟩, ⟨82, "DU/1982/210"⟩, ⟨92, "DU/1997/557"⟩, ⟨94, "DU/2003/873"⟩, ⟨104, "DU/2004/1291"⟩, ⟨113, "DU/2019/2019"⟩, ⟨113, "DU/2009/1240"⟩, ⟨120, "DU/2001/508"⟩, ⟨121, "DU/2019/2019"⟩, ⟨129, "DU/2022/1812"⟩, ⟨130, "DU/1964/93"⟩, ⟨131, "DU/1982/210"⟩, ⟨136, "DU/1982/210"⟩, ⟨137, "DU/1982/210"⟩, ⟨148, "DU/2003/873"⟩, ⟨152, "DU/1982/210"⟩, ⟨155, "DU/1982/210"⟩, ⟨164, "DU/1982/210"⟩, ⟨167, "DU/2025/620"⟩, ⟨168, "DU/2025/1556"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨55, "DU/2015/1705"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_651
