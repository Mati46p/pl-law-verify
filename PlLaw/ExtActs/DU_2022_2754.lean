import PlLaw.Ext

/-! DU/2022/2754: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2754
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | "DU/2026/734" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1964/93"⟩, ⟨4, "DU/1974/141"⟩, ⟨5, "DU/2011/235"⟩, ⟨7, "DU/1974/141"⟩, ⟨8, "DU/2003/873"⟩, ⟨15, "DU/2025/620"⟩, ⟨15, "DU/2018/647"⟩, ⟨16, "DU/2025/620"⟩, ⟨16, "DU/2005/565"⟩, ⟨17, "DU/2018/647"⟩, ⟨17, "DU/1997/769"⟩, ⟨18, "DU/2018/647"⟩, ⟨21, "DU/2011/235"⟩, ⟨22, "DU/2003/873"⟩, ⟨28, "DU/2018/647"⟩, ⟨29, "DU/1997/769"⟩, ⟨30, "DU/1991/350"⟩, ⟨32, "DU/2004/2135"⟩, ⟨33, "DU/2004/2135"⟩, ⟨34, "DU/1974/141"⟩, ⟨34, "DU/1998/887"⟩, ⟨34, "DU/2025/621"⟩, ⟨43, "DU/1964/93"⟩, ⟨43, "DU/2025/621"⟩, ⟨46, "DU/1991/350"⟩, ⟨48, "DU/1998/887"⟩, ⟨50, "DU/1974/141"⟩, ⟨55, "DU/1974/141"⟩, ⟨57, "DU/1974/141"⟩, ⟨57, "DU/2018/646"⟩, ⟨63, "DU/1964/93"⟩, ⟨65, "DU/1964/93"⟩, ⟨66, "DU/2011/235"⟩, ⟨66, "DU/2018/646"⟩, ⟨68, "DU/1974/141"⟩, ⟨72, "DU/2018/647"⟩, ⟨77, "DU/1974/141"⟩, ⟨78, "DU/1974/141"⟩, ⟨79, "DU/1964/93"⟩, ⟨84, "DU/2018/647"⟩, ⟨90, "DU/2011/235"⟩, ⟨102, "DU/1964/93"⟩, ⟨108, "DU/1974/141"⟩, ⟨109, "DU/2019/848"⟩, ⟨110, "DU/2002/1679"⟩, ⟨120, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨125, "DU/2018/1629"⟩, ⟨129, "DU/2007/589"⟩, ⟨130, "DU/2007/589"⟩, ⟨136, "DU/2007/589"⟩, ⟨138, "DU/1974/141"⟩, ⟨141, "DU/1974/141"⟩, ⟨149, "DU/1974/141"⟩, ⟨152, "DU/1974/141"⟩, ⟨163, "DU/2003/873"⟩, ⟨171, "DU/1974/141"⟩, ⟨174, "DU/2018/1668"⟩, ⟨176, "DU/2003/2255"⟩, ⟨177, "DU/2003/2255"⟩, ⟨178, "DU/2018/1668"⟩, ⟨192, "DU/2026/734"⟩, ⟨235, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨236, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2754
