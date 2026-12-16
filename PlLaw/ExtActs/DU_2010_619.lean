import PlLaw.Ext

/-! DU/2010/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2018/1668"⟩, ⟨11, "DU/2018/1668"⟩, ⟨137, "DU/1960/168"⟩, ⟨153, "DU/2016/2259"⟩, ⟨245, "DU/2010/618"⟩, ⟨265, "DU/2018/1668"⟩, ⟨270, "DU/2016/2259"⟩, ⟨301, "DU/2018/1668"⟩, ⟨305, "DU/2018/1668"⟩, ⟨306, "DU/2018/1668"⟩, ⟨314, "DU/2018/1668"⟩, ⟨325, "DU/2016/2259"⟩, ⟨330, "DU/2018/1668"⟩, ⟨343, "DU/2016/64"⟩, ⟨365, "DU/2010/618"⟩, ⟨377, "DU/2018/1668"⟩, ⟨392, "DU/2018/1668"⟩, ⟨451, "DU/2010/618"⟩, ⟨452, "DU/2010/618"⟩, ⟨454, "DU/2010/618"⟩, ⟨499, "DU/1991/464"⟩, ⟨501, "DU/1997/741"⟩, ⟨513, "DU/1974/141"⟩, ⟨534, "DU/2018/1668"⟩, ⟨648, "DU/2018/1668"⟩, ⟨657, "DU/2018/1668"⟩, ⟨664, "DU/2025/621"⟩, ⟨667, "DU/1994/83"⟩, ⟨673, "DU/1982/214"⟩, ⟨719, "DU/1994/83"⟩, ⟨719, "DU/2003/1300"⟩, ⟨737, "DU/2018/1668"⟩, ⟨746, "DU/1998/1118"⟩, ⟨749, "DU/1994/83"⟩, ⟨774, "DU/1974/141"⟩, ⟨827, "DU/1964/296"⟩, ⟨845, "DU/2010/620"⟩, ⟨847, "DU/2025/621"⟩, ⟨848, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_619
