import PlLaw.Ext

/-! DU/2006/1225: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1225
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1408" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2017/59"⟩, ⟨16, "DU/2006/127"⟩, ⟨17, "DU/2001/44"⟩, ⟨104, "DU/2001/747"⟩, ⟨116, "DU/2023/588"⟩, ⟨122, "DU/1960/168"⟩, ⟨308, "DU/2011/657"⟩, ⟨309, "DU/2001/1381"⟩, ⟨319, "DU/2011/654"⟩, ⟨353, "DU/2011/654"⟩, ⟨379, "DU/2001/1381"⟩, ⟨381, "DU/2011/696"⟩, ⟨382, "DU/1960/168"⟩, ⟨397, "DU/1985/49"⟩, ⟨398, "DU/2018/1668"⟩, ⟨469, "DU/2005/1399"⟩, ⟨618, "DU/2022/24"⟩, ⟨619, "DU/2022/24"⟩, ⟨710, "DU/1985/49"⟩, ⟨715, "DU/1985/49"⟩, ⟨716, "DU/2004/287"⟩, ⟨717, "DU/2004/287"⟩, ⟨745, "DU/1985/49"⟩, ⟨746, "DU/2004/287"⟩, ⟨762, "DU/2016/1947"⟩, ⟨788, "DU/2004/287"⟩, ⟨812, "DU/1974/141"⟩, ⟨846, "DU/1964/93"⟩, ⟨917, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨939, "DU/2001/634"⟩, ⟨940, "DU/2001/1408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1225
