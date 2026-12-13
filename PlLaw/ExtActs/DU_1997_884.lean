import PlLaw.Ext

/-! DU/1997/884: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_884
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨59, "DU/1964/93"⟩, ⟨269, "DU/1971/114"⟩, ⟨270, "DU/1990/198"⟩, ⟨270, "DU/1991/179"⟩, ⟨270, "DU/1993/127"⟩, ⟨270, "DU/1993/212"⟩, ⟨270, "DU/1993/646"⟩, ⟨270, "DU/1994/627"⟩, ⟨270, "DU/1995/310"⟩, ⟨270, "DU/1995/426"⟩, ⟨270, "DU/1995/700"⟩, ⟨270, "DU/1995/713"⟩, ⟨270, "DU/1997/44"⟩, ⟨270, "DU/1997/272"⟩, ⟨270, "DU/1997/348"⟩, ⟨270, "DU/1997/471"⟩, ⟨270, "DU/1997/554"⟩, ⟨270, "DU/1997/602"⟩, ⟨270, "DU/1997/733"⟩, ⟨270, "DU/1997/740"⟩, ⟨270, "DU/1997/769"⟩, ⟨275, "DU/1995/713"⟩, ⟨275, "DU/1997/72"⟩, ⟨275, "DU/1997/554"⟩, ⟨275, "DU/1997/715"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨270, "DU/1988/324"⟩, ⟨270, "DU/1990/149"⟩, ⟨270, "DU/1990/504"⟩, ⟨270, "DU/1991/128"⟩, ⟨270, "DU/1991/321"⟩, ⟨270, "DU/1991/452"⟩, ⟨270, "DU/1991/457"⟩, ⟨270, "DU/1991/460"⟩, ⟨270, "DU/1994/96"⟩, ⟨270, "DU/1995/446"⟩, ⟨270, "DU/1996/177"⟩, ⟨270, "DU/1996/199"⟩, ⟨270, "DU/1997/117"⟩, ⟨270, "DU/1997/369"⟩, ⟨270, "DU/1997/591"⟩, ⟨270, "DU/1997/677"⟩, ⟨270, "DU/1997/783"⟩, ⟨275, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_884
