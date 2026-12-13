import PlLaw.Ext

/-! DU/1995/601: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_601
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/518" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1990/96" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/227" => .uchylony
  | "DU/1991/473" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1993/600" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/396" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/504" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨0, "DU/1990/191"⟩, ⟨0, "DU/1990/199"⟩, ⟨0, "DU/1990/253"⟩, ⟨0, "DU/1992/428"⟩, ⟨0, "DU/1992/499"⟩, ⟨0, "DU/1993/78"⟩, ⟨0, "DU/1994/397"⟩, ⟨0, "DU/1994/593"⟩, ⟨78, "DU/1994/591"⟩, ⟨105, "DU/1992/428"⟩, ⟨108, "DU/1995/504"⟩, ⟨113, "DU/1994/396"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/518"⟩, ⟨0, "DU/1991/18"⟩, ⟨0, "DU/1991/473"⟩, ⟨0, "DU/1995/368"⟩, ⟨56, "DU/1990/96"⟩, ⟨56, "DU/1991/227"⟩, ⟨56, "DU/1993/205"⟩, ⟨78, "DU/1993/344"⟩, ⟨78, "DU/1994/344"⟩, ⟨78, "DU/1994/685"⟩, ⟨78, "DU/1995/390"⟩, ⟨78, "DU/1991/18"⟩, ⟨83, "DU/1991/473"⟩, ⟨105, "DU/1994/344"⟩, ⟨108, "DU/1993/600"⟩, ⟨108, "DU/1994/509"⟩, ⟨113, "DU/1994/195"⟩, ⟨158, "DU/1990/96"⟩, ⟨159, "DU/1991/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_601
