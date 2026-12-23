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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1668"⟩, ⟨11, "DU/2018/1668"⟩, ⟨12, "DU/2023/1972"⟩, ⟨12, "DU/2001/1381"⟩, ⟨13, "DU/2011/1039"⟩, ⟨15, "DU/2011/654"⟩, ⟨16, "DU/2018/1668"⟩, ⟨22, "DU/2018/1668"⟩, ⟨54, "DU/1974/141"⟩, ⟨55, "DU/2000/306"⟩, ⟨57, "DU/2018/1668"⟩, ⟨61, "DU/2018/1668"⟩, ⟨64, "DU/2006/1592"⟩, ⟨119, "DU/2018/1668"⟩, ⟨127, "DU/2018/1668"⟩, ⟨131, "DU/2018/1668"⟩, ⟨132, "DU/2018/1668"⟩, ⟨133, "DU/2018/1668"⟩, ⟨135, "DU/2018/1668"⟩, ⟨137, "DU/2018/1668"⟩, ⟨139, "DU/2018/1668"⟩, ⟨146, "DU/2018/1668"⟩, ⟨159, "DU/2018/1668"⟩, ⟨170, "DU/2011/654"⟩, ⟨202, "DU/1997/152"⟩, ⟨203, "DU/2001/1381"⟩, ⟨205, "DU/2006/1410"⟩, ⟨206, "DU/2015/1994"⟩, ⟨207, "DU/2017/599"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨204, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2024
