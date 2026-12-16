import PlLaw.Ext

/-! DU/2001/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/584" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1688" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2023/177" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/44"⟩, ⟨1, "DU/2022/2185"⟩, ⟨2, "DU/2022/2254"⟩, ⟨3, "DU/2023/177"⟩, ⟨4, "DU/2023/412"⟩, ⟨5, "DU/2023/588"⟩, ⟨7, "DU/2022/2185"⟩, ⟨8, "DU/2022/2254"⟩, ⟨9, "DU/2023/177"⟩, ⟨10, "DU/2023/412"⟩, ⟨11, "DU/2023/588"⟩, ⟨78, "DU/2016/1947"⟩, ⟨85, "DU/2022/24"⟩, ⟨105, "DU/2022/1370"⟩, ⟨106, "DU/2023/588"⟩, ⟨107, "DU/2003/2221"⟩, ⟨116, "DU/2022/1370"⟩, ⟨117, "DU/2023/588"⟩, ⟨228, "DU/2006/1225"⟩, ⟨229, "DU/2001/811"⟩, ⟨235, "DU/2004/593"⟩, ⟨236, "DU/2004/593"⟩, ⟨239, "DU/2004/593"⟩, ⟨240, "DU/2004/593"⟩, ⟨328, "DU/1974/141"⟩, ⟨362, "DU/1960/168"⟩, ⟨413, "DU/2018/646"⟩, ⟨430, "DU/2018/646"⟩, ⟨525, "DU/1960/168"⟩, ⟨577, "DU/1998/1118"⟩, ⟨632, "DU/1997/926"⟩, ⟨666, "DU/2018/646"⟩, ⟨755, "DU/1997/926"⟩, ⟨755, "DU/1960/168"⟩, ⟨756, "DU/2023/588"⟩, ⟨756, "DU/2022/1370"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1688"⟩, ⟨764, "DU/1996/584"⟩, ⟨780, "DU/1996/584"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_44
