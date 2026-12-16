import PlLaw.Ext

/-! DU/2019/447: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_447
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2009/1240"⟩, ⟨13, "DU/2023/605"⟩, ⟨16, "DU/2018/1668"⟩, ⟨18, "DU/1997/152"⟩, ⟨20, "DU/2018/1668"⟩, ⟨37, "DU/2006/1592"⟩, ⟨39, "DU/1974/141"⟩, ⟨72, "DU/1964/93"⟩, ⟨82, "DU/2006/1592"⟩, ⟨127, "DU/2006/1592"⟩, ⟨178, "DU/2023/605"⟩, ⟨186, "DU/2004/2135"⟩, ⟨188, "DU/2004/2135"⟩, ⟨191, "DU/2011/657"⟩, ⟨217, "DU/2018/1668"⟩, ⟨217, "DU/2018/2024"⟩, ⟨218, "DU/2008/730"⟩, ⟨244, "DU/1974/141"⟩, ⟨267, "DU/1960/168"⟩, ⟨277, "DU/1993/211"⟩, ⟨282, "DU/2005/565"⟩, ⟨311, "DU/2018/1668"⟩, ⟨314, "DU/2009/1240"⟩, ⟨337, "DU/2004/2135"⟩, ⟨345, "DU/2023/605"⟩, ⟨381, "DU/2011/1092"⟩, ⟨423, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_447
