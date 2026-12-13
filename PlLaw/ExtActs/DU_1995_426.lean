import PlLaw.Ext

/-! DU/1995/426: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_426
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/137" => .uchylony
  | "DU/1989/441" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/486" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/206"⟩, ⟨0, "DU/1991/24"⟩, ⟨0, "DU/1991/474"⟩, ⟨0, "DU/1994/385"⟩, ⟨23, "DU/1992/78"⟩, ⟨23, "DU/1993/127"⟩, ⟨23, "DU/1966/151"⟩, ⟨26, "DU/1993/646"⟩, ⟨26, "DU/1995/25"⟩, ⟨27, "DU/1991/179"⟩, ⟨27, "DU/1993/127"⟩, ⟨27, "DU/1993/212"⟩, ⟨27, "DU/1993/646"⟩, ⟨27, "DU/1994/627"⟩, ⟨27, "DU/1995/310"⟩, ⟨30, "DU/1991/474"⟩, ⟨32, "DU/1990/206"⟩, ⟨32, "DU/1991/24"⟩, ⟨32, "DU/1991/474"⟩, ⟨32, "DU/1994/385"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1989/137"⟩, ⟨0, "DU/1989/441"⟩, ⟨0, "DU/1991/450"⟩, ⟨0, "DU/1995/17"⟩, ⟨0, "DU/1986/202"⟩, ⟨20, "DU/1991/512"⟩, ⟨20, "DU/1994/1"⟩, ⟨23, "DU/1991/161"⟩, ⟨26, "DU/1993/486"⟩, ⟨26, "DU/1980/111"⟩, ⟨27, "DU/1988/324"⟩, ⟨27, "DU/1990/149"⟩, ⟨27, "DU/1990/504"⟩, ⟨27, "DU/1991/128"⟩, ⟨27, "DU/1991/321"⟩, ⟨27, "DU/1991/452"⟩, ⟨27, "DU/1991/457"⟩, ⟨27, "DU/1991/460"⟩, ⟨27, "DU/1994/96"⟩, ⟨31, "DU/1986/202"⟩, ⟨32, "DU/1989/137"⟩, ⟨32, "DU/1989/441"⟩, ⟨32, "DU/1991/450"⟩, ⟨32, "DU/1995/17"⟩, ⟨32, "DU/1986/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_426
