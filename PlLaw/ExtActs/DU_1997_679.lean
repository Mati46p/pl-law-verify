import PlLaw.Ext

/-! DU/1997/679: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_679
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/274" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2024/1840" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2016/2261"⟩, ⟨29, "DU/1996/561"⟩, ⟨35, "DU/2016/1202"⟩, ⟨50, "DU/1974/141"⟩, ⟨53, "DU/2016/1202"⟩, ⟨61, "DU/1960/168"⟩, ⟨81, "DU/2010/1228"⟩, ⟨82, "DU/2001/1198"⟩, ⟨92, "DU/2006/708"⟩, ⟨128, "DU/1998/872"⟩, ⟨128, "DU/2024/1840"⟩, ⟨128, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨122, "DU/1992/274"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_679
