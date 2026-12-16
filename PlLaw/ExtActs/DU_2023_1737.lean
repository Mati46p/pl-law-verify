import PlLaw.Ext

/-! DU/2023/1737: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1737
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2023/1737" => .obowiazujacy
  | "DU/2025/759" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2005/565"⟩, ⟨7, "DU/1997/348"⟩, ⟨9, "DU/2011/981"⟩, ⟨12, "DU/2000/1037"⟩, ⟨13, "DU/2000/1037"⟩, ⟨14, "DU/2007/905"⟩, ⟨24, "DU/1997/348"⟩, ⟨29, "DU/2003/844"⟩, ⟨32, "DU/2008/1656"⟩, ⟨35, "DU/1991/234"⟩, ⟨43, "DU/1998/1118"⟩, ⟨59, "DU/1997/553"⟩, ⟨79, "DU/1997/553"⟩, ⟨97, "DU/1997/553"⟩, ⟨100, "DU/1964/296"⟩, ⟨109, "DU/1994/163"⟩, ⟨139, "DU/1998/887"⟩, ⟨153, "DU/2007/905"⟩, ⟨161, "DU/2009/1240"⟩, ⟨188, "DU/2023/1737"⟩, ⟨202, "DU/2025/759"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1737
