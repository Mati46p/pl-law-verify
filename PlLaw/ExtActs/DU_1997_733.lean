import PlLaw.Ext

/-! DU/1997/733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/174"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨50, "DU/1988/324"⟩, ⟨50, "DU/1990/149"⟩, ⟨50, "DU/1990/198"⟩, ⟨50, "DU/1990/504"⟩, ⟨50, "DU/1991/128"⟩, ⟨50, "DU/1991/179"⟩, ⟨50, "DU/1991/321"⟩, ⟨50, "DU/1991/452"⟩, ⟨50, "DU/1991/457"⟩, ⟨50, "DU/1991/460"⟩, ⟨50, "DU/1993/127"⟩, ⟨50, "DU/1993/212"⟩, ⟨50, "DU/1993/646"⟩, ⟨50, "DU/1994/96"⟩, ⟨50, "DU/1994/627"⟩, ⟨50, "DU/1995/310"⟩, ⟨50, "DU/1995/426"⟩, ⟨50, "DU/1995/446"⟩, ⟨50, "DU/1995/700"⟩, ⟨50, "DU/1995/713"⟩, ⟨50, "DU/1996/177"⟩, ⟨50, "DU/1996/199"⟩, ⟨50, "DU/1997/44"⟩, ⟨50, "DU/1997/117"⟩, ⟨50, "DU/1997/272"⟩, ⟨50, "DU/1997/348"⟩, ⟨50, "DU/1997/369"⟩, ⟨50, "DU/1997/471"⟩, ⟨50, "DU/1997/554"⟩, ⟨50, "DU/1997/591"⟩, ⟨50, "DU/1997/602"⟩, ⟨50, "DU/1997/677"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_733
