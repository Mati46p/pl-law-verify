import PlLaw.Ext

/-! DU/1995/713: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_713
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/226" => .uchylony
  | "DU/1973/197" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/492" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨280, "DU/1990/198"⟩, ⟨280, "DU/1991/179"⟩, ⟨280, "DU/1993/127"⟩, ⟨280, "DU/1993/212"⟩, ⟨280, "DU/1993/646"⟩, ⟨280, "DU/1994/627"⟩, ⟨280, "DU/1995/310"⟩, ⟨280, "DU/1995/426"⟩, ⟨280, "DU/1995/700"⟩, ⟨283, "DU/1991/444"⟩, ⟨283, "DU/1992/85"⟩, ⟨283, "DU/1992/254"⟩, ⟨283, "DU/1994/3"⟩, ⟨283, "DU/1994/627"⟩, ⟨284, "DU/1992/254"⟩, ⟨297, "DU/1990/198"⟩, ⟨297, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨280, "DU/1988/324"⟩, ⟨280, "DU/1990/149"⟩, ⟨280, "DU/1990/504"⟩, ⟨280, "DU/1991/128"⟩, ⟨280, "DU/1991/321"⟩, ⟨280, "DU/1991/452"⟩, ⟨280, "DU/1991/457"⟩, ⟨280, "DU/1991/460"⟩, ⟨280, "DU/1994/96"⟩, ⟨280, "DU/1995/446"⟩, ⟨284, "DU/1991/492"⟩, ⟨284, "DU/1994/415"⟩, ⟨297, "DU/1973/197"⟩, ⟨297, "DU/1959/226"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_713
