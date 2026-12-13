import PlLaw.Ext

/-! DU/1996/561: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_561
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1986/88" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/498" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/372" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/457" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1991/6" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/486" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/235" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/357" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1964/93"⟩, ⟨17, "DU/1991/329"⟩, ⟨17, "DU/1991/444"⟩, ⟨17, "DU/1991/464"⟩, ⟨17, "DU/1993/82"⟩, ⟨17, "DU/1993/280"⟩, ⟨17, "DU/1994/3"⟩, ⟨17, "DU/1994/547"⟩, ⟨17, "DU/1995/791"⟩, ⟨17, "DU/1981/122"⟩, ⟨18, "DU/1992/84"⟩, ⟨18, "DU/1996/110"⟩, ⟨183, "DU/1993/646"⟩, ⟨183, "DU/1995/25"⟩, ⟨183, "DU/1995/426"⟩, ⟨255, "DU/1974/141"⟩, ⟨330, "DU/1981/123"⟩, ⟨330, "DU/1987/181"⟩, ⟨330, "DU/1990/99"⟩, ⟨330, "DU/1991/6"⟩, ⟨330, "DU/1996/110"⟩, ⟨352, "DU/1991/329"⟩, ⟨352, "DU/1991/444"⟩, ⟨352, "DU/1991/464"⟩, ⟨352, "DU/1993/82"⟩, ⟨352, "DU/1993/280"⟩, ⟨352, "DU/1994/3"⟩, ⟨352, "DU/1994/547"⟩, ⟨352, "DU/1995/791"⟩, ⟨352, "DU/1981/122"⟩, ⟨353, "DU/1987/181"⟩, ⟨353, "DU/1990/99"⟩, ⟨353, "DU/1991/6"⟩, ⟨353, "DU/1996/110"⟩, ⟨353, "DU/1981/123"⟩, ⟨354, "DU/1993/82"⟩, ⟨354, "DU/1996/235"⟩, ⟨354, "DU/1996/496"⟩, ⟨357, "DU/1994/163"⟩, ⟨358, "DU/1994/591"⟩, ⟨358, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/1991/80"⟩, ⟨17, "DU/1994/368"⟩, ⟨17, "DU/1995/2"⟩, ⟨17, "DU/1995/474"⟩, ⟨17, "DU/1996/405"⟩, ⟨18, "DU/1990/19"⟩, ⟨18, "DU/1990/59"⟩, ⟨18, "DU/1990/298"⟩, ⟨18, "DU/1991/372"⟩, ⟨18, "DU/1991/457"⟩, ⟨18, "DU/1991/491"⟩, ⟨18, "DU/1994/1"⟩, ⟨183, "DU/1993/486"⟩, ⟨183, "DU/1996/357"⟩, ⟨183, "DU/1980/111"⟩, ⟨330, "DU/1986/88"⟩, ⟨330, "DU/1989/57"⟩, ⟨352, "DU/1991/80"⟩, ⟨352, "DU/1994/368"⟩, ⟨352, "DU/1995/2"⟩, ⟨352, "DU/1995/474"⟩, ⟨352, "DU/1996/405"⟩, ⟨353, "DU/1986/88"⟩, ⟨353, "DU/1989/57"⟩, ⟨357, "DU/1996/335"⟩, ⟨358, "DU/1990/298"⟩, ⟨358, "DU/1990/498"⟩, ⟨358, "DU/1991/253"⟩, ⟨358, "DU/1991/480"⟩, ⟨358, "DU/1994/685"⟩, ⟨358, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_561
