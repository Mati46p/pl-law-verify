import PlLaw.Ext

/-! DU/1997/740: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_740
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/323" => .uchylony
  | "DU/1961/42" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/733" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨162, "DU/1990/198"⟩, ⟨162, "DU/1991/179"⟩, ⟨162, "DU/1993/127"⟩, ⟨162, "DU/1993/212"⟩, ⟨162, "DU/1993/646"⟩, ⟨162, "DU/1994/627"⟩, ⟨162, "DU/1995/310"⟩, ⟨162, "DU/1995/426"⟩, ⟨162, "DU/1995/700"⟩, ⟨162, "DU/1995/713"⟩, ⟨162, "DU/1997/44"⟩, ⟨162, "DU/1997/272"⟩, ⟨162, "DU/1997/348"⟩, ⟨162, "DU/1997/471"⟩, ⟨162, "DU/1997/554"⟩, ⟨162, "DU/1997/602"⟩, ⟨162, "DU/1997/733"⟩, ⟨233, "DU/1974/141"⟩, ⟨308, "DU/1989/192"⟩, ⟨308, "DU/1997/31"⟩, ⟨308, "DU/1997/554"⟩, ⟨309, "DU/1990/198"⟩, ⟨309, "DU/1991/179"⟩, ⟨309, "DU/1993/127"⟩, ⟨309, "DU/1993/212"⟩, ⟨309, "DU/1993/646"⟩, ⟨309, "DU/1994/627"⟩, ⟨309, "DU/1995/310"⟩, ⟨309, "DU/1995/426"⟩, ⟨309, "DU/1995/700"⟩, ⟨309, "DU/1995/713"⟩, ⟨309, "DU/1997/44"⟩, ⟨309, "DU/1997/272"⟩, ⟨309, "DU/1997/348"⟩, ⟨309, "DU/1997/471"⟩, ⟨309, "DU/1997/554"⟩, ⟨309, "DU/1997/602"⟩, ⟨309, "DU/1997/733"⟩, ⟨314, "DU/1993/29"⟩, ⟨314, "DU/1994/591"⟩, ⟨314, "DU/1996/496"⟩, ⟨314, "DU/1997/484"⟩, ⟨322, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨162, "DU/1988/324"⟩, ⟨162, "DU/1990/149"⟩, ⟨162, "DU/1990/504"⟩, ⟨162, "DU/1991/128"⟩, ⟨162, "DU/1991/321"⟩, ⟨162, "DU/1991/452"⟩, ⟨162, "DU/1991/457"⟩, ⟨162, "DU/1991/460"⟩, ⟨162, "DU/1994/96"⟩, ⟨162, "DU/1995/446"⟩, ⟨162, "DU/1996/177"⟩, ⟨162, "DU/1996/199"⟩, ⟨162, "DU/1997/117"⟩, ⟨162, "DU/1997/369"⟩, ⟨162, "DU/1997/591"⟩, ⟨162, "DU/1997/677"⟩, ⟨308, "DU/1961/43"⟩, ⟨308, "DU/1983/35"⟩, ⟨308, "DU/1988/324"⟩, ⟨309, "DU/1988/324"⟩, ⟨309, "DU/1990/149"⟩, ⟨309, "DU/1990/504"⟩, ⟨309, "DU/1991/128"⟩, ⟨309, "DU/1991/321"⟩, ⟨309, "DU/1991/452"⟩, ⟨309, "DU/1991/457"⟩, ⟨309, "DU/1991/460"⟩, ⟨309, "DU/1994/96"⟩, ⟨309, "DU/1995/446"⟩, ⟨309, "DU/1996/177"⟩, ⟨309, "DU/1996/199"⟩, ⟨309, "DU/1997/117"⟩, ⟨309, "DU/1997/369"⟩, ⟨309, "DU/1997/591"⟩, ⟨309, "DU/1997/677"⟩, ⟨314, "DU/1992/360"⟩, ⟨314, "DU/1994/2"⟩, ⟨314, "DU/1994/369"⟩, ⟨314, "DU/1994/703"⟩, ⟨314, "DU/1989/22"⟩, ⟨321, "DU/1946/323"⟩, ⟨322, "DU/1961/42"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_740
