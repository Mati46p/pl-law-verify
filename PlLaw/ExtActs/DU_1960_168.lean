import PlLaw.Ext

/-! DU/1960/168: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1960_168
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨7, "DU/1960/168"⟩, ⟨9, "DU/1960/168"⟩, ⟨10, "DU/1960/168"⟩, ⟨13, "DU/1960/168"⟩, ⟨15, "DU/1997/926"⟩, ⟨16, "DU/1960/168"⟩, ⟨21, "DU/1960/168"⟩, ⟨26, "DU/1960/168"⟩, ⟨28, "DU/1960/168"⟩, ⟨29, "DU/1960/168"⟩, ⟨30, "DU/1960/168"⟩, ⟨65, "DU/2005/565"⟩, ⟨67, "DU/2002/1204"⟩, ⟨175, "DU/2020/2320"⟩, ⟨199, "DU/2020/2320"⟩, ⟨201, "DU/2020/2320"⟩, ⟨204, "DU/2012/1529"⟩, ⟨208, "DU/2020/2320"⟩, ⟨218, "DU/2020/2320"⟩, ⟨235, "DU/2012/1529"⟩, ⟨259, "DU/2012/1529"⟩, ⟨294, "DU/2005/1398"⟩, ⟨304, "DU/2012/1529"⟩, ⟨321, "DU/2020/2320"⟩, ⟨378, "DU/2005/565"⟩, ⟨393, "DU/2005/565"⟩, ⟨533, "DU/2016/996"⟩, ⟨635, "DU/2012/1529"⟩, ⟨757, "DU/2010/1700"⟩, ⟨937, "DU/2015/978"⟩, ⟨938, "DU/2020/1298"⟩, ⟨939, "DU/2020/1298"⟩, ⟨945, "DU/1966/151"⟩, ⟨968, "DU/2005/565"⟩, ⟨972, "DU/2005/565"⟩, ⟨1122, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1960_168
