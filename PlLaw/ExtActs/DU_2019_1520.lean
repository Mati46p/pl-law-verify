import PlLaw.Ext

/-! DU/2019/1520: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1520
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1018" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨43, "DU/2005/565"⟩, ⟨65, "DU/2016/1947"⟩, ⟨84, "DU/1997/348"⟩, ⟨89, "DU/1997/926"⟩, ⟨111, "DU/2006/708"⟩, ⟨113, "DU/1997/939"⟩, ⟨114, "DU/2011/715"⟩, ⟨116, "DU/1999/930"⟩, ⟨119, "DU/2009/11"⟩, ⟨131, "DU/2004/535"⟩, ⟨140, "DU/2016/1947"⟩, ⟨143, "DU/2004/535"⟩, ⟨145, "DU/2018/723"⟩, ⟨149, "DU/2019/1018"⟩, ⟨200, "DU/1997/348"⟩, ⟨200, "DU/2009/11"⟩, ⟨200, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1520
