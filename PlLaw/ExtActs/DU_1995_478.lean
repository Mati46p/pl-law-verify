import PlLaw.Ext

/-! DU/1995/478: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_478
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/502" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1964/94" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1988/326" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/98" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/418" => .uchylony
  | "DU/1991/480" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/201" => .uchylony
  | "DU/1993/21" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/17" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/17"⟩, ⟨0, "DU/1994/591"⟩, ⟨91, "DU/1964/94"⟩, ⟨91, "DU/1994/591"⟩, ⟨92, "DU/1993/646"⟩, ⟨92, "DU/1994/163"⟩, ⟨92, "DU/1994/406"⟩, ⟨92, "DU/1994/419"⟩, ⟨92, "DU/1994/547"⟩, ⟨92, "DU/1994/627"⟩, ⟨92, "DU/1995/25"⟩, ⟨92, "DU/1995/433"⟩, ⟨92, "DU/1992/86"⟩, ⟨115, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/344"⟩, ⟨0, "DU/1993/21"⟩, ⟨0, "DU/1993/201"⟩, ⟨91, "DU/1934/502"⟩, ⟨91, "DU/1946/321"⟩, ⟨91, "DU/1950/312"⟩, ⟨91, "DU/1969/95"⟩, ⟨91, "DU/1988/326"⟩, ⟨91, "DU/1990/98"⟩, ⟨91, "DU/1990/298"⟩, ⟨91, "DU/1991/155"⟩, ⟨91, "DU/1991/418"⟩, ⟨91, "DU/1991/480"⟩, ⟨92, "DU/1993/482"⟩, ⟨92, "DU/1994/2"⟩, ⟨92, "DU/1994/368"⟩, ⟨92, "DU/1994/602"⟩, ⟨115, "DU/1990/298"⟩, ⟨115, "DU/1991/253"⟩, ⟨115, "DU/1991/480"⟩, ⟨115, "DU/1994/685"⟩, ⟨130, "DU/1990/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_478
