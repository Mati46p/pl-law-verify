import PlLaw.Ext

/-! DU/2022/2463: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2463
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2011/1092"⟩, ⟨25, "DU/1991/425"⟩, ⟨26, "DU/2003/873"⟩, ⟨37, "DU/1974/141"⟩, ⟨42, "DU/2019/2019"⟩, ⟨46, "DU/2009/1240"⟩, ⟨50, "DU/2019/2019"⟩, ⟨66, "DU/2005/114"⟩, ⟨67, "DU/2006/1592"⟩, ⟨68, "DU/2006/1592"⟩, ⟨69, "DU/1974/141"⟩, ⟨70, "DU/2000/306"⟩, ⟨75, "DU/2006/1592"⟩, ⟨141, "DU/1974/141"⟩, ⟨144, "DU/2009/1240"⟩, ⟨152, "DU/2009/1240"⟩, ⟨155, "DU/2009/1240"⟩, ⟨176, "DU/1994/163"⟩, ⟨195, "DU/1960/168"⟩, ⟨231, "DU/1960/168"⟩, ⟨236, "DU/1960/168"⟩, ⟨238, "DU/2005/565"⟩, ⟨267, "DU/2024/1473"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2463
