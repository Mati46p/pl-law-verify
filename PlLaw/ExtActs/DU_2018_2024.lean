import PlLaw.Ext

/-! DU/2018/2024: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2024
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/1668"⟩, ⟨10, "DU/2018/1668"⟩, ⟨10, "DU/2023/1972"⟩, ⟨10, "DU/2001/1381"⟩, ⟨10, "DU/2011/1039"⟩, ⟨12, "DU/2011/654"⟩, ⟨14, "DU/2018/1668"⟩, ⟨20, "DU/2018/1668"⟩, ⟨52, "DU/1974/141"⟩, ⟨53, "DU/2000/306"⟩, ⟨55, "DU/2018/1668"⟩, ⟨59, "DU/2018/1668"⟩, ⟨62, "DU/2006/1592"⟩, ⟨115, "DU/2018/1668"⟩, ⟨122, "DU/2018/1668"⟩, ⟨126, "DU/2018/1668"⟩, ⟨127, "DU/2018/1668"⟩, ⟨128, "DU/2018/1668"⟩, ⟨130, "DU/2018/1668"⟩, ⟨131, "DU/2018/1668"⟩, ⟨138, "DU/2018/1668"⟩, ⟨146, "DU/2018/1668"⟩, ⟨157, "DU/2011/654"⟩, ⟨188, "DU/1997/152"⟩, ⟨189, "DU/2001/1381"⟩, ⟨191, "DU/2006/1410"⟩, ⟨192, "DU/2015/1994"⟩, ⟨193, "DU/2017/599"⟩, ⟨196, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨190, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2024
