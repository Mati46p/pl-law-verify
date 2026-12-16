import PlLaw.Ext

/-! DU/2022/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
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
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1974/117"⟩, ⟨3, "DU/1991/24"⟩, ⟨4, "DU/1991/75"⟩, ⟨5, "DU/1994/36"⟩, ⟨6, "DU/1994/214"⟩, ⟨7, "DU/1998/1118"⟩, ⟨8, "DU/2002/1673"⟩, ⟨9, "DU/2002/1674"⟩, ⟨10, "DU/2003/1268"⟩, ⟨11, "DU/2004/1252"⟩, ⟨12, "DU/2006/1824"⟩, ⟨13, "DU/2008/1507"⟩, ⟨14, "DU/2008/1656"⟩, ⟨15, "DU/2009/800"⟩, ⟨16, "DU/2012/637"⟩, ⟨17, "DU/2019/303"⟩, ⟨42, "DU/1991/350"⟩, ⟨43, "DU/2001/734"⟩, ⟨44, "DU/2004/593"⟩, ⟨45, "DU/2019/1622"⟩, ⟨46, "DU/2003/2255"⟩, ⟨48, "DU/2004/2135"⟩, ⟨50, "DU/1991/24"⟩, ⟨51, "DU/1994/36"⟩, ⟨52, "DU/1994/214"⟩, ⟨53, "DU/1998/1118"⟩, ⟨55, "DU/2018/2192"⟩, ⟨62, "DU/1991/350"⟩, ⟨63, "DU/1997/939"⟩, ⟨64, "DU/2012/855"⟩, ⟨65, "DU/2020/321"⟩, ⟨66, "DU/2021/432"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1358
