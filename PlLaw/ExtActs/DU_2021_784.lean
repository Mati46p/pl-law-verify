import PlLaw.Ext

/-! DU/2021/784: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_784
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1227"⟩, ⟨6, "DU/1982/80"⟩, ⟨7, "DU/1991/444"⟩, ⟨8, "DU/1994/414"⟩, ⟨22, "DU/2001/18"⟩, ⟨25, "DU/2002/1112"⟩, ⟨28, "DU/2003/717"⟩, ⟨29, "DU/2003/789"⟩, ⟨36, "DU/2003/721"⟩, ⟨44, "DU/2008/865"⟩, ⟨47, "DU/2009/340"⟩, ⟨55, "DU/2009/700"⟩, ⟨65, "DU/2010/675"⟩, ⟨66, "DU/2010/963"⟩, ⟨76, "DU/2011/981"⟩, ⟨84, "DU/2011/789"⟩, ⟨94, "DU/2013/21"⟩, ⟨97, "DU/2015/1265"⟩, ⟨108, "DU/2017/820"⟩, ⟨116, "DU/2017/1566"⟩, ⟨120, "DU/2018/1089"⟩, ⟨129, "DU/2019/630"⟩, ⟨139, "DU/2019/1589"⟩, ⟨148, "DU/2019/1924"⟩, ⟨158, "DU/2021/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_784
