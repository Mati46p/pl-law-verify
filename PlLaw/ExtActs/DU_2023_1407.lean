import PlLaw.Ext

/-! DU/2023/1407: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1407
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1974/117"⟩, ⟨3, "DU/1991/24"⟩, ⟨4, "DU/1991/75"⟩, ⟨5, "DU/1994/36"⟩, ⟨6, "DU/1994/214"⟩, ⟨7, "DU/1998/1118"⟩, ⟨8, "DU/2002/1673"⟩, ⟨9, "DU/2002/1674"⟩, ⟨9, "DU/2003/1268"⟩, ⟨10, "DU/2004/1252"⟩, ⟨11, "DU/2006/1824"⟩, ⟨12, "DU/2008/1507"⟩, ⟨13, "DU/2008/1656"⟩, ⟨14, "DU/2009/800"⟩, ⟨15, "DU/2012/637"⟩, ⟨16, "DU/2019/303"⟩, ⟨47, "DU/2001/734"⟩, ⟨48, "DU/2004/593"⟩, ⟨49, "DU/2019/1622"⟩, ⟨50, "DU/2003/2255"⟩, ⟨53, "DU/1991/350"⟩, ⟨54, "DU/2004/2135"⟩, ⟨56, "DU/1991/24"⟩, ⟨57, "DU/1994/36"⟩, ⟨58, "DU/1994/214"⟩, ⟨59, "DU/1998/1118"⟩, ⟨78, "DU/2024/1615"⟩, ⟨80, "DU/2018/2192"⟩, ⟨81, "DU/2020/321"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1407
