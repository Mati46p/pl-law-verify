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
  | "DU/2011/887" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1982/210"⟩, ⟨8, "DU/2003/873"⟩, ⟨13, "DU/2022/1812"⟩, ⟨21, "DU/2017/59"⟩, ⟨33, "DU/2022/1812"⟩, ⟨37, "DU/1982/210"⟩, ⟨45, "DU/2025/620"⟩, ⟨46, "DU/2025/620"⟩, ⟨48, "DU/2025/620"⟩, ⟨50, "DU/2003/1143"⟩, ⟨51, "DU/2004/593"⟩, ⟨52, "DU/2003/2255"⟩, ⟨53, "DU/2011/887"⟩, ⟨54, "DU/1994/535"⟩, ⟨56, "DU/2026/986"⟩, ⟨70, "DU/2006/550"⟩, ⟨72, "DU/2018/646"⟩, ⟨73, "DU/2003/873"⟩, ⟨82, "DU/1982/210"⟩, ⟨84, "DU/1982/210"⟩, ⟨94, "DU/1997/557"⟩, ⟨96, "DU/2003/873"⟩, ⟨106, "DU/2004/1291"⟩, ⟨115, "DU/2019/2019"⟩, ⟨115, "DU/2009/1240"⟩, ⟨122, "DU/2001/508"⟩, ⟨123, "DU/2019/2019"⟩, ⟨131, "DU/2022/1812"⟩, ⟨132, "DU/1964/93"⟩, ⟨133, "DU/1982/210"⟩, ⟨138, "DU/1982/210"⟩, ⟨139, "DU/1982/210"⟩, ⟨150, "DU/2003/873"⟩, ⟨160, "DU/1982/210"⟩, ⟨163, "DU/1982/210"⟩, ⟨172, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_651
