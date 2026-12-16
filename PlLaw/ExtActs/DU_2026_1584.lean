import PlLaw.Ext

/-! DU/2026/1584: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1584
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨3, "DU/2004/1291"⟩, ⟨5, "DU/1997/348"⟩, ⟨12, "DU/2009/1240"⟩, ⟨15, "DU/1992/86"⟩, ⟨27, "DU/2019/1532"⟩, ⟨42, "DU/2009/1240"⟩, ⟨46, "DU/2015/478"⟩, ⟨52, "DU/2022/835"⟩, ⟨53, "DU/2022/835"⟩, ⟨54, "DU/2022/835"⟩, ⟨55, "DU/2016/1947"⟩, ⟨84, "DU/1997/553"⟩, ⟨119, "DU/1964/296"⟩, ⟨158, "DU/1964/296"⟩, ⟨162, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1584
