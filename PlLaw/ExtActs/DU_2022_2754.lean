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
  | "DU/2004/2135" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1964/93"⟩, ⟨4, "DU/1974/141"⟩, ⟨5, "DU/2011/235"⟩, ⟨6, "DU/1974/141"⟩, ⟨7, "DU/2003/873"⟩, ⟨14, "DU/2025/620"⟩, ⟨14, "DU/2018/647"⟩, ⟨15, "DU/2025/620"⟩, ⟨15, "DU/2005/565"⟩, ⟨16, "DU/2018/647"⟩, ⟨16, "DU/1997/769"⟩, ⟨17, "DU/2018/647"⟩, ⟨20, "DU/2011/235"⟩, ⟨21, "DU/2003/873"⟩, ⟨22, "DU/2003/873"⟩, ⟨27, "DU/2018/647"⟩, ⟨28, "DU/1997/769"⟩, ⟨37, "DU/1991/350"⟩, ⟨41, "DU/2004/2135"⟩, ⟨42, "DU/2004/2135"⟩, ⟨43, "DU/1974/141"⟩, ⟨44, "DU/1998/887"⟩, ⟨45, "DU/2025/621"⟩, ⟨64, "DU/1964/93"⟩, ⟨65, "DU/2025/621"⟩, ⟨69, "DU/1991/350"⟩, ⟨75, "DU/1998/887"⟩, ⟨78, "DU/1974/141"⟩, ⟨89, "DU/1974/141"⟩, ⟨92, "DU/1974/141"⟩, ⟨93, "DU/1974/141"⟩, ⟨97, "DU/2018/646"⟩, ⟨104, "DU/1964/93"⟩, ⟨106, "DU/1964/93"⟩, ⟨107, "DU/2011/235"⟩, ⟨108, "DU/2018/646"⟩, ⟨111, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨116, "DU/2018/647"⟩, ⟨124, "DU/1974/141"⟩, ⟨125, "DU/1974/141"⟩, ⟨126, "DU/1964/93"⟩, ⟨131, "DU/2018/647"⟩, ⟨143, "DU/2011/235"⟩, ⟨158, "DU/1964/93"⟩, ⟨168, "DU/1974/141"⟩, ⟨169, "DU/2019/848"⟩, ⟨172, "DU/2002/1679"⟩, ⟨182, "DU/1974/141"⟩, ⟨183, "DU/1974/141"⟩, ⟨186, "DU/1974/141"⟩, ⟨187, "DU/2018/1629"⟩, ⟨191, "DU/2007/589"⟩, ⟨192, "DU/2007/589"⟩, ⟨198, "DU/2007/589"⟩, ⟨200, "DU/1974/141"⟩, ⟨203, "DU/1974/141"⟩, ⟨211, "DU/1974/141"⟩, ⟨214, "DU/1974/141"⟩, ⟨225, "DU/2003/873"⟩, ⟨233, "DU/1974/141"⟩, ⟨241, "DU/2018/1668"⟩, ⟨243, "DU/2003/2255"⟩, ⟨244, "DU/2003/2255"⟩, ⟨245, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2754
