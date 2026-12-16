import PlLaw.Ext

/-! DU/1999/401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1988/324" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1997/1026" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/733" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/783" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/884"⟩, ⟨0, "DU/1997/1043"⟩, ⟨0, "DU/1998/714"⟩, ⟨12, "DU/1990/198"⟩, ⟨12, "DU/1991/179"⟩, ⟨12, "DU/1993/127"⟩, ⟨12, "DU/1993/212"⟩, ⟨12, "DU/1993/646"⟩, ⟨12, "DU/1994/627"⟩, ⟨12, "DU/1995/310"⟩, ⟨12, "DU/1995/426"⟩, ⟨12, "DU/1995/700"⟩, ⟨12, "DU/1995/713"⟩, ⟨12, "DU/1997/44"⟩, ⟨12, "DU/1997/272"⟩, ⟨12, "DU/1997/348"⟩, ⟨12, "DU/1997/471"⟩, ⟨12, "DU/1997/554"⟩, ⟨12, "DU/1997/602"⟩, ⟨12, "DU/1997/733"⟩, ⟨12, "DU/1997/740"⟩, ⟨12, "DU/1997/769"⟩, ⟨12, "DU/1997/884"⟩, ⟨13, "DU/1995/713"⟩, ⟨13, "DU/1997/72"⟩, ⟨13, "DU/1997/554"⟩, ⟨13, "DU/1997/715"⟩, ⟨13, "DU/1997/884"⟩, ⟨13, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1988/324"⟩, ⟨12, "DU/1990/149"⟩, ⟨12, "DU/1991/128"⟩, ⟨12, "DU/1991/321"⟩, ⟨12, "DU/1991/452"⟩, ⟨12, "DU/1991/457"⟩, ⟨12, "DU/1991/460"⟩, ⟨12, "DU/1994/96"⟩, ⟨12, "DU/1995/446"⟩, ⟨12, "DU/1996/177"⟩, ⟨12, "DU/1996/199"⟩, ⟨12, "DU/1997/117"⟩, ⟨12, "DU/1997/369"⟩, ⟨12, "DU/1997/591"⟩, ⟨12, "DU/1997/677"⟩, ⟨12, "DU/1997/783"⟩, ⟨12, "DU/1997/1026"⟩, ⟨13, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_401
