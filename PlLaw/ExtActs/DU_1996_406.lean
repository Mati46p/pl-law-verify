import PlLaw.Ext

/-! DU/1996/406: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_406
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/405" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/357" => .uchylony
  | "DU/1996/61" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1993/29"⟩, ⟨4, "DU/1993/127"⟩, ⟨4, "DU/1993/646"⟩, ⟨4, "DU/1994/591"⟩, ⟨4, "DU/1995/654"⟩, ⟨5, "DU/1991/329"⟩, ⟨5, "DU/1991/444"⟩, ⟨5, "DU/1991/464"⟩, ⟨5, "DU/1993/82"⟩, ⟨5, "DU/1993/280"⟩, ⟨5, "DU/1994/3"⟩, ⟨5, "DU/1994/547"⟩, ⟨5, "DU/1995/791"⟩, ⟨5, "DU/1981/122"⟩, ⟨11, "DU/1994/591"⟩, ⟨94, "DU/1994/591"⟩, ⟨101, "DU/1993/29"⟩, ⟨101, "DU/1993/127"⟩, ⟨101, "DU/1993/646"⟩, ⟨101, "DU/1994/591"⟩, ⟨101, "DU/1995/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1992/359"⟩, ⟨4, "DU/1994/369"⟩, ⟨4, "DU/1995/18"⟩, ⟨4, "DU/1996/61"⟩, ⟨4, "DU/1996/357"⟩, ⟨4, "DU/1989/21"⟩, ⟨5, "DU/1991/80"⟩, ⟨5, "DU/1994/368"⟩, ⟨5, "DU/1995/2"⟩, ⟨5, "DU/1995/474"⟩, ⟨73, "DU/1995/405"⟩, ⟨73, "DU/1990/88"⟩, ⟨94, "DU/1990/298"⟩, ⟨94, "DU/1991/253"⟩, ⟨94, "DU/1991/480"⟩, ⟨94, "DU/1994/685"⟩, ⟨101, "DU/1992/359"⟩, ⟨101, "DU/1994/369"⟩, ⟨101, "DU/1995/18"⟩, ⟨101, "DU/1996/61"⟩, ⟨101, "DU/1996/357"⟩, ⟨101, "DU/1989/21"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_406
